import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:taskora/core/constants/cache_constants.dart';
import 'package:taskora/core/helpers/cache_helper.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/notifications/data/repositories/fcm_token_repository.dart';

part 'fcm_token_state.dart';

@injectable
class FcmTokenCubit extends Cubit<FcmTokenState> {
  FcmTokenCubit(this._repository) : super(const FcmTokenState.idle());

  final FcmTokenRepository _repository;

  static StreamSubscription<String>? _refreshSub;
  static int? _refreshListenerUserId;
  static int? _lastSyncedUserId;
  static String? _lastSyncedToken;
  static Future<void>? _inFlightSync;

  Future<void> start({required int userId}) async {
    emit(const FcmTokenState.loading());
    try {
      await syncCurrentToken(userId: userId);
      _listenForTokenRefresh(userId);
      emit(const FcmTokenState.ready());
    } catch (e) {
      logD('[FCM] start error: $e');
      emit(FcmTokenState.error(e.toString()));
    }
  }

  Future<void> syncCurrentToken({
    required int userId,
    bool force = false,
  }) async {
    final existingSync = _inFlightSync;
    if (existingSync != null) {
      await existingSync;
    }

    final sync = _syncCurrentToken(userId: userId, force: force);
    _inFlightSync = sync;
    try {
      await sync;
    } finally {
      if (identical(_inFlightSync, sync)) {
        _inFlightSync = null;
      }
    }
  }

  Future<void> _syncCurrentToken({
    required int userId,
    required bool force,
  }) async {
    final token = await _getCurrentToken();

    if (token == null || token.isEmpty) {
      logW('[FCM] token is empty; skipping backend sync for userId=$userId');
      return;
    }

    final alreadySynced =
        _lastSyncedUserId == userId && _lastSyncedToken == token;
    if (!force && alreadySynced) {
      logD('[FCM] token already synced for userId=$userId');
      return;
    }

    final response = await _repository.updateFcmToken(token: token);
    if (response.success == false) {
      throw Exception(response.message ?? 'Failed to update FCM token');
    }

    _lastSyncedUserId = userId;
    _lastSyncedToken = token;
    logD(
      '[FCM] update response: ${response.message ?? 'success'} '
      'for userId=${response.data?.userId ?? userId}',
    );
  }

  Future<String?> _getCurrentToken() async {
    final token = await FirebaseMessaging.instance.getToken();

    if (token != null && token.isNotEmpty) {
      await CacheHelper.setSecuredString(CacheConstants.fcmToken, token);
      logD('[FCM] fetched token: ${_previewToken(token)}');
      return token;
    }

    final cachedToken = await CacheHelper.getSecuredString(
      CacheConstants.fcmToken,
    );
    logD('[FCM] using cached token: ${_previewToken(cachedToken)}');
    return cachedToken;
  }

  void _listenForTokenRefresh(int userId) {
    if (_refreshSub != null && _refreshListenerUserId == userId) return;

    unawaited(_refreshSub?.cancel());
    _refreshListenerUserId = userId;
    _refreshSub = FirebaseMessaging.instance.onTokenRefresh.listen(
      (newToken) async {
        logD('[FCM] token refreshed: ${_previewToken(newToken)}');
        try {
          await CacheHelper.setSecuredString(CacheConstants.fcmToken, newToken);
          await syncCurrentToken(userId: userId, force: true);
        } catch (e) {
          logD('[FCM] update error (refresh): $e');
        }
      },
      onError: (e) => logD('[FCM] onTokenRefresh stream error: $e'),
    );
  }

  Future<void> stop() async {
    await _refreshSub?.cancel();
    _refreshSub = null;
    _refreshListenerUserId = null;
    _lastSyncedUserId = null;
    _lastSyncedToken = null;
  }

  String _previewToken(String? token) {
    if (token == null || token.isEmpty) return 'null';
    return token.length <= 20 ? token : '${token.substring(0, 20)}...';
  }

  @override
  Future<void> close() async {
    await stop();
    return super.close();
  }
}

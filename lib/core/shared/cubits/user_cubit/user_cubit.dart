import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/database/user_cache_service.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_state.dart';
import 'package:taskora/core/shared/models/user_model.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/notifications/presentation/cubits/fcm_token_cubit.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit() : super(const UserState.initial()) {
    loadUser();
  }

  static UserCubit get(context) => BlocProvider.of<UserCubit>(context);

  Future<void> loadUser() async {
    try {
      emit(const UserState.loading());
      final user = await UserCacheService.getUser();

      if (user != null) {
        emit(UserState.loaded(user: user));
        logI('User loaded successfully: ${user.firstName} ${user.lastName}');
        _registerFcmTokenIfNeeded(user.id);
      } else {
        emit(const UserState.error(message: 'No user found'));
        logW('No user found in cache');
      }
    } catch (e) {
      logE('Error loading user: $e');
      emit(const UserState.error(message: 'Failed to load user'));
    }
  }

  void _registerFcmTokenIfNeeded(int? userId) {
    if (userId == null) return;
    unawaited(di<FcmTokenCubit>().start(userId: userId));
  }

  Future<void> syncFcmTokenForCachedUser() async {
    try {
      final user = await UserCacheService.getUser();
      final userId = user?.id;
      if (userId == null) return;

      await di<FcmTokenCubit>().syncCurrentToken(userId: userId);
    } catch (e) {
      logE('Error syncing FCM token for cached user: $e');
    }
  }

  Future<void> updateUser(UserModel user) async {
    try {
      await UserCacheService.saveUser(user);
      emit(UserState.loaded(user: user));
      logI('User updated successfully');
    } catch (e) {
      logE('Error updating user: $e');
      emit(const UserState.error(message: 'Failed to update user'));
    }
  }

  Future<void> clearUser() async {
    try {
      await UserCacheService.deleteUser();
      await di<FcmTokenCubit>().stop();
      emit(const UserState.initial());
      logI('User cleared successfully');
    } catch (e) {
      logE('Error clearing user: $e');
    }
  }
}

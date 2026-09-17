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

  // Guards against re-sending the same device's FCM token on every
  // loadUser() call (e.g. settings_view.dart reloads it on each visit).
  int? _fcmRegisteredForUserId;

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

  // FcmTokenCubit was wired up (repository, API call) but never actually
  // invoked anywhere in the app, so the backend never learned this device's
  // FCM token and could never target it with a push. loadUser() succeeding
  // is the one place guaranteed to fire both on cold start with an existing
  // session and after login, so it's the right hook for this one-time
  // registration per logged-in user.
  void _registerFcmTokenIfNeeded(int? userId) {
    if (userId == null || _fcmRegisteredForUserId == userId) return;
    _fcmRegisteredForUserId = userId;
    di<FcmTokenCubit>().start(userId: userId);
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
      emit(const UserState.initial());
      _fcmRegisteredForUserId = null;
      logI('User cleared successfully');
    } catch (e) {
      logE('Error clearing user: $e');
    }
  }
}

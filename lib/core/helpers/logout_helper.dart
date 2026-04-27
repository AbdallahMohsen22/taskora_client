import 'package:flutter/material.dart';
import 'package:taskora/core/config/app_navigator.dart';
import 'package:taskora/core/helpers/cache_helper.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/utils/logger.dart';

class LogoutHelper {
  static Future<void> logout() async {
    try {
      logI('Logging out user...');
      
      // Clear all cached data
      await CacheHelper.clearAllSecuredData();
      await CacheHelper.clearData();
      
      // Navigate to login screen and clear history
      if (AppNavigator.navigatorKey.currentState != null) {
        AppNavigator.navigatorKey.currentState!.pushNamedAndRemoveUntil(
          Routes.login,
          (route) => false,
        );
      }
    } catch (e) {
      logE('Error during logout: $e');
    }
  }
}

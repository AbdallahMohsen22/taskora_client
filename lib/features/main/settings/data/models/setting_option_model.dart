import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/database/user_cache_service.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/helpers/cache_helper.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/cubits/language_cubit/language_cubit.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora/core/shared/widgets/default_dialog.dart';

class SettingOption {
  const SettingOption({required this.title, required this.onTap});

  final String title;
  final VoidCallback onTap;
}

List<SettingOption> getSettingsOptions(BuildContext context) => [
  SettingOption(
    title: context.tr.account_settings,
    onTap: () async {
      // Navigate to profile and wait for result
      final result = await context.pushNamed(Routes.profilePage);
      // If profile was updated, reload user data
      if (result == true && context.mounted) {
        context.read<UserCubit>().loadUser();
      }
    },
  ),
  /*SettingOption(
    title: context.tr.myConversations,
    onTap: () => context.pushNamed(Routes.myChats),
  ),*/
  SettingOption(
    title: context.tr.notifications,
    onTap: () => context.pushNamed(Routes.notifications),
  ),
  //SettingOption(title: context.tr.personal_details, onTap: () {}),
  /*SettingOption(
    title: context.tr.my_favorites,
    onTap: () => context.pushNamed(Routes.favorites),
  ),*/
  SettingOption(
    title: context.tr.packages,
    onTap: () => context.pushNamed(Routes.packages),
  ),
  SettingOption(
    title: context.tr.taskora_gifts,
    onTap: () => context.pushNamed(Routes.gifts),
  ),

  // SettingOption(
  //   title: context.tr.advertisements,
  //   onTap: () {
  //     context.pushNamed(
  //       Routes.ads,
  //     );
  //   },
  // ),
  // SettingOption(
  //   title: context.tr.auctions,
  //   onTap: () {
  //     context.pushNamed(
  //       Routes.auctions,
  //     );
  //   },
  // ),
  /*SettingOption(
    title: context.tr.tabs_offers,
    onTap: () => context.pushNamed(
      Routes.offersView,
    ),
  ),*/

  // SettingOption(
  //   title: context.tr.add_ad,
  //   onTap: () => context.pushNamed(
  //     Routes.addListing,
  //     arguments: ListingType.advertisement,
  //   ),
  // ),
  // SettingOption(
  //   title: context.tr.add_auction,
  //   onTap: () => context.pushNamed(
  //     Routes.addListing,
  //     arguments: ListingType.auction,
  //   ),
  // ),
  /*SettingOption(
    title: context.tr.technical_support,
    onTap: () => context.pushNamed(Routes.technicalSupport),
  ),*/
  SettingOption(
    title: context.tr.privacyPolicy,
    onTap: () => context.pushNamed(Routes.privacyPolicy),
  ),
  SettingOption(
    title: context.tr.wallet,
    onTap: () {
      context.pushNamed(Routes.chargeBalanceView);
    },
  ),
  SettingOption(
    title: context.tr.about_app,
    onTap: () => context.pushNamed(Routes.aboutApp),
  ),
  //SettingOption(title: context.tr.alerts, onTap: () {}),
  //SettingOption(title: context.tr.updates, onTap: () {}),
  SettingOption(
    title: context.tr.change_language,
    onTap: () => context.read<LanguageCubit>().toggleLanguage(),
  ),
  SettingOption(
    title: context.tr.delete_account,
    onTap: () async {
      final confirm = await showDialog<bool>(
        context: context,
        builder: (context) => DefaultAlertDialog(
          title: context.tr.delete_account,
          message: context.tr.delete_account_confirmation,
          icon: Icons.delete_outline_rounded,
          isDestructive: true,
          confirmText: context.tr.common_delete,
          cancelText: context.tr.common_cancel,
          onConfirm: () => Navigator.pop(context, true),
          onCancel: () => Navigator.pop(context, false),
        ),
      );

      if (confirm == true && context.mounted) {
        await _clearSessionAndGoToLogin(context);
      }
    },
  ),
  SettingOption(
    title: context.tr.logout,
    onTap: () async {
      final confirm = await showDialog<bool>(
        context: context,
        builder: (context) => DefaultAlertDialog(
          title: context.tr.logout,
          message: context.tr.logout_confirmation,
          icon: Icons.logout_rounded,
          isDestructive: true,
          confirmText: context.tr.logout,
          cancelText: context.tr.common_cancel,
          onConfirm: () => Navigator.pop(context, true),
          onCancel: () => Navigator.pop(context, false),
        ),
      );

      if (confirm == true && context.mounted) {
        await _clearSessionAndGoToLogin(context);
      }
    },
  ),
];

Future<void> _clearSessionAndGoToLogin(BuildContext context) async {
  final navigator = Navigator.of(context);
  // Clear secure storage (tokens), shared prefs and cached user data
  await CacheHelper.clearAllSecuredData();
  await CacheHelper.clearData();
  await UserCacheService.clearAll();

  if (!navigator.mounted) return;
  await navigator.pushNamedAndRemoveUntil(Routes.login, (route) => false);
}

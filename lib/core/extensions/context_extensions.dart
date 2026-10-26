import 'package:flutter/material.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/generated/l10n.dart';
import 'package:toastification/toastification.dart';

extension ContextExtensions on BuildContext {
  Future<T?> pushNamed<T>(String routeName, {Object? arguments}) {
    return Navigator.of(this).pushNamed(routeName, arguments: arguments);
  }

  Future<T?> pushReplacementNamed<T>(String routeName, {Object? arguments}) {
    return Navigator.of(
      this,
    ).pushReplacementNamed(routeName, arguments: arguments);
  }

  Future<T?> pushNamedAndRemoveUntil<T>(
    String routeName, {
    required RoutePredicate predicate,
    Object? arguments,
  }) {
    return Navigator.of(
      this,
    ).pushNamedAndRemoveUntil(routeName, predicate, arguments: arguments);
  }

  void pop<T>(T? result) => Navigator.of(this).pop(result);

  ScaffoldMessengerState get scaffoldMessenger => ScaffoldMessenger.of(this);

  S get tr => S.of(this);

  // void defaultSnackBar(String content, {Color? color, Color? textColor}) {
  // ScaffoldMessenger.of(this).showSnackBar(
  //       SnackBar(
  //         content: Text(
  //           content,
  //           style: TextStyle(color: textColor),
  //         ),
  //         backgroundColor: color,
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.all(
  //             Radius.circular(
  //               Dimensions.r15,
  //             ),
  //           ),
  //         ),
  //         behavior: SnackBarBehavior.floating,
  //       ),
  //     );
  //   }

  void defaultSnackBar({
    required String title,
    required String description,
    ToastificationType? type,
    Color? textColor,
  }) {
    final resolvedType = type ?? ToastificationType.info;
    final palette = _ToastPalette.fromType(resolvedType);
    final foregroundColor = textColor ?? palette.foregroundColor;

    toastification.show(
      context: this,
      type: resolvedType,
      style: ToastificationStyle.flatColored,
      title: Text(
        title,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: CustomTextStyle.kTextStyleF14.copyWith(
          color: foregroundColor,
          fontWeight: Dimensions.w700Bold,
        ),
      ),
      description: Text(
        description,
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
        style: CustomTextStyle.kTextStyleF12.copyWith(
          color: foregroundColor.withValues(alpha: 0.78),
          fontWeight: Dimensions.w400Regular,
        ),
      ),
      icon: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: palette.iconBackgroundColor,
          shape: BoxShape.circle,
        ),
        child: Icon(
          palette.icon,
          color: palette.primaryColor,
          size: 20,
        ),
      ),
      alignment: Alignment.topCenter,
      autoCloseDuration: const Duration(seconds: 4),
      animationDuration: const Duration(milliseconds: 260),
      animationBuilder: (context, animation, alignment, child) {
        final curvedAnimation = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );

        return FadeTransition(
          opacity: curvedAnimation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, -0.16),
              end: Offset.zero,
            ).animate(curvedAnimation),
            child: child,
          ),
        );
      },
      primaryColor: palette.primaryColor,
      backgroundColor: palette.backgroundColor,
      foregroundColor: foregroundColor,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      borderRadius: BorderRadius.circular(Dimensions.r15),
      borderSide: BorderSide(color: palette.borderColor),
      boxShadow: const [
        BoxShadow(
          color: AppColors.shadowDark,
          blurRadius: 22,
          offset: Offset(0, 10),
        ),
      ],
      closeButton: const ToastCloseButton(showType: CloseButtonShowType.none),
      applyBlurEffect: true,
      showProgressBar: false,
      closeOnClick: true,
      dragToClose: true,
      direction: Directionality.of(this),
    );
  }

  String localizeBackendMessage(String message) {
    final normalized = message
        .trim()
        .replaceAll(String.fromCharCode(0x2019), "'")
        .replaceAll('`', "'")
        .toLowerCase();
    final isArabic = Localizations.localeOf(this).languageCode == 'ar';

    switch (normalized) {
      case "we've just sent you an otp on whatsapp. enter it within 10 minutes to continue.":
        return isArabic
            ? '\u0623\u0631\u0633\u0644\u0646\u0627 \u0644\u0643 \u0631\u0645\u0632 \u0627\u0644\u062a\u062d\u0642\u0642 \u0639\u0628\u0631 \u0648\u0627\u062a\u0633\u0627\u0628. \u0623\u062f\u062e\u0644\u0647 \u062e\u0644\u0627\u0644 10 \u062f\u0642\u0627\u0626\u0642 \u0644\u0644\u0645\u062a\u0627\u0628\u0639\u0629.'
            : 'We sent you an OTP on WhatsApp. Enter it within 10 minutes to continue.';
      case "we've just sent a verification code to your email. enter it within 10 minutes to continue.":
        return isArabic
            ? '\u0623\u0631\u0633\u0644\u0646\u0627 \u0644\u0643 \u0631\u0645\u0632 \u0627\u0644\u062a\u062d\u0642\u0642 \u0625\u0644\u0649 \u0628\u0631\u064a\u062f\u0643 \u0627\u0644\u0625\u0644\u0643\u062a\u0631\u0648\u0646\u064a. \u0623\u062f\u062e\u0644\u0647 \u062e\u0644\u0627\u0644 10 \u062f\u0642\u0627\u0626\u0642 \u0644\u0644\u0645\u062a\u0627\u0628\u0639\u0629.'
            : 'We sent a verification code to your email. Enter it within 10 minutes to continue.';
      default:
        return message;
    }
  }

  double get queryWidth => MediaQuery.of(this).size.width;

  double get queryHeight => MediaQuery.of(this).size.height;

  TextScaler get queryText => MediaQuery.of(this).textScaler;

  String localizeAuctionStatus(String? status) {
    if (status == null || status.isEmpty) return '';
    final isArabic = Localizations.localeOf(this).languageCode == 'ar';
    final normalized = status.toLowerCase().replaceAll('-', '_').trim();
    if (isArabic) {
      switch (normalized) {
        case 'under_revision':
        case 'under-revision':
        case 'under revision':
        case 'تحت المراجعه':
        case 'تحت المراجعة':
          return 'تحت المراجعه';
        case 'active':
        case 'running':
        case 'ongoing':
        case 'جارى':
        case 'جاري':
          return 'جاري';
        case 'ended':
        case 'finished':
        case 'منتهى':
        case 'منتهي':
          return 'منتهي';
        case 'scheduled':
        case 'upcoming':
        case 'soon':
        case 'قريباً':
        case 'قادم':
          return 'قادم';
        default:
          return status;
      }
    } else {
      switch (normalized) {
        case 'under_revision':
        case 'under-revision':
        case 'under revision':
          return 'Under Revision';
        case 'active':
        case 'running':
        case 'ongoing':
        case 'جاري':
        case 'جارى':
          return 'Active';
        case 'ended':
        case 'finished':
        case 'منتهي':
        case 'منتهى':
          return 'Ended';
        case 'scheduled':
        case 'upcoming':
        case 'soon':
        case 'قادم':
        case 'قريباً':
          return 'Scheduled';
        default:
          if (status.isNotEmpty) {
            return status[0].toUpperCase() + status.substring(1);
          }
          return status;
      }
    }
  }
}

class _ToastPalette {
  const _ToastPalette({
    required this.primaryColor,
    required this.backgroundColor,
    required this.iconBackgroundColor,
    required this.borderColor,
    required this.foregroundColor,
    required this.icon,
  });

  final Color primaryColor;
  final Color backgroundColor;
  final Color iconBackgroundColor;
  final Color borderColor;
  final Color foregroundColor;
  final IconData icon;

  factory _ToastPalette.fromType(ToastificationType type) {
    if (type == ToastificationType.success) {
      return const _ToastPalette(
        primaryColor: AppColors.successGreen,
        backgroundColor: Color(0xFFF0FBF3),
        iconBackgroundColor: Color(0xFFE0F6E5),
        borderColor: Color(0xFFD3EEDD),
        foregroundColor: Color(0xFF173B22),
        icon: Icons.check_rounded,
      );
    }

    if (type == ToastificationType.error) {
      return const _ToastPalette(
        primaryColor: AppColors.errorRed,
        backgroundColor: Color(0xFFFFF2F2),
        iconBackgroundColor: Color(0xFFFFE1E1),
        borderColor: Color(0xFFFFD1D1),
        foregroundColor: Color(0xFF4A1717),
        icon: Icons.close_rounded,
      );
    }

    if (type == ToastificationType.warning) {
      return const _ToastPalette(
        primaryColor: AppColors.pendingOrange,
        backgroundColor: Color(0xFFFFF8EA),
        iconBackgroundColor: Color(0xFFFFEBC3),
        borderColor: Color(0xFFFFDEA1),
        foregroundColor: Color(0xFF4B3514),
        icon: Icons.priority_high_rounded,
      );
    }

    if (type == ToastificationType.info) {
      return const _ToastPalette(
        primaryColor: AppColors.primaryBlue,
        backgroundColor: Color(0xFFEFFAFF),
        iconBackgroundColor: Color(0xFFDDF5FB),
        borderColor: Color(0xFFCBEAF2),
        foregroundColor: Color(0xFF12353C),
        icon: Icons.info_outline_rounded,
      );
    }

    return const _ToastPalette(
      primaryColor: AppColors.primaryBlue,
      backgroundColor: Color(0xFFF6FAFB),
      iconBackgroundColor: Color(0xFFE6F5F8),
      borderColor: Color(0xFFD8E9ED),
      foregroundColor: AppColors.black,
      icon: Icons.notifications_none_rounded,
    );
  }
}

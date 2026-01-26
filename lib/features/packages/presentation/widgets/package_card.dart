import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/packages/data/models/get_all_packages_response_model.dart';
import 'package:taskora/features/packages/presentation/views/package_subscription_arguments.dart';

class PackageCard extends StatelessWidget {
  const PackageCard({required this.package, super.key});

  final PackageItem package;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280.w,
      margin: EdgeInsets.all(8.r),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.grey.shade200,
        border: Border.all(color: AppColors.primaryBlue, width: 1.2),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        children: [
          Text(
            _getLocalizedTitle() ?? 'UnKnown Package',
            style: CustomTextStyle.kTextStyleF16.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.primaryBlue,
            ),
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
          hGap35,
          if (package.price != null) ...[
            Text(
              "SAR ${package.price}",
              style: CustomTextStyle.kTextStyleF12.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.primaryBlue,
              ),
              overflow: TextOverflow.ellipsis,
            ),
            hGap15,
          ],
          Text(
            _getLocalizedDescription() ?? 'Package description',
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: CustomTextStyle.kTextStyleF12.copyWith(
              fontWeight: FontWeight.w400,
              color: AppColors.primaryBlue,
            ),
          ),
          hGap15,
          if (package.services != null && package.services!.isNotEmpty) ...[
            Text(
              '${context.tr.servicesIncluded}: ${package.services!.length}',
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: CustomTextStyle.kTextStyleF10.copyWith(
                fontWeight: FontWeight.w400,
                color: AppColors.primaryBlue,
              ),
            ),
            hGap15,
          ],
          const Spacer(),
          ElevatedButton(
            onPressed: () {
              // Navigator.of(context).push(
              //   MaterialPageRoute(
              //     builder: (context) =>
              //         PackageSubscriptionView(package: package),
              //   ),
              // );
              context.pushNamed(
                Routes.packageSubscription,
                arguments: PackageSubscription(
                  package: package,
                ),
              );
            },
            child: Text(context.tr.subscribe),
          ),
        ],
      ),
    );
  }

  String? _getLocalizedTitle() {
    // For now, return English title. You can implement localization logic here
    return Intl.getCurrentLocale() == "en" ? package.titleEn : package.titleAr;
  }

  String? _getLocalizedDescription() {
    // For now, return English description. You can implement localization logic here
    return Intl.getCurrentLocale() == "en"
        ? package.descriptionEn
        : package.descriptionAr;
  }
}

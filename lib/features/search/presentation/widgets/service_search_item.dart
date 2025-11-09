import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/constants/api_constants.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/services/data/models/get_all_services_response_model.dart';

class ServiceSearchItem extends StatelessWidget {
  const ServiceSearchItem({required this.service, super.key});

  final ServiceItem service;

  String _getImageUrl() {
    if (service.image != null && service.image!.isNotEmpty) {
      final imagePath = service.image!;
      if (imagePath.startsWith('http')) {
        return imagePath;
      }
      return '${ApiConstants.imageUrl}$imagePath';
    }
    return '';
  }

  String _getServiceName(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    if (isArabic) {
      return service.nameAr ?? service.nameEn ?? '';
    }
    return service.nameEn ?? service.nameAr ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (service.id != null) {
          context.pushNamed(
            Routes.serviceDetails,
            arguments: service.id,
          );
        }
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: AppColors.grey.shade200,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Service Image
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: _getImageUrl().isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: _getImageUrl(),
                      width: 80.w,
                      height: 80.h,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        width: 80.w,
                        height: 80.h,
                        color: AppColors.grey.shade200,
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        width: 80.w,
                        height: 80.h,
                        color: AppColors.grey.shade200,
                        child: const Icon(Icons.image_not_supported),
                      ),
                    )
                  : Container(
                      width: 80.w,
                      height: 80.h,
                      color: AppColors.grey.shade200,
                      child: const Icon(Icons.image_not_supported),
                    ),
            ),
            wGap10,
            // Service Name and Price
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _getServiceName(context),
                    style: CustomTextStyle.kTextStyleF14.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.black,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  hGap8,
                  if (service.price != null && service.price!.isNotEmpty)
                    Text(
                      '${service.price} ﷼',
                      style: CustomTextStyle.kTextStyleF16.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

}


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/ads/data/models/one_advertisement_details_response_model.dart';
import 'package:taskora/generated/assets.dart';

class LocationAndPublicFacilitiesSection extends StatelessWidget {
  const LocationAndPublicFacilitiesSection({
    this.location,
    super.key,
  });

  final AdvertisementLocation? location;

  String _formatLocation() {
    if (location == null) return '';
    final lat = location!.lat ?? '';
    final long = location!.long ?? '';
    if (lat.isEmpty && long.isEmpty) return '';
    return '${lat.isNotEmpty ? lat : 'N/A'}, ${long.isNotEmpty ? long : 'N/A'}';
  }

  void _viewLocationOnMap(BuildContext context) {
    if (location == null || location!.lat == null || location!.long == null) {
      return;
    }

    final lat = double.tryParse(location!.lat ?? '');
    final lng = double.tryParse(location!.long ?? '');

    if (lat == null || lng == null) {
      return;
    }

    context.pushNamed(
      Routes.viewLocationOnMap,
      arguments: {
        'lat': lat,
        'lng': lng,
        'address': _formatLocation(),
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasLocation = location != null &&
        location!.lat != null &&
        location!.long != null &&
        location!.lat!.isNotEmpty &&
        location!.long!.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr.location_and_public_facilities,
          style: CustomTextStyle.kTextStyleF16.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        hGap15,
        if (hasLocation)
          GestureDetector(
            onTap: () => _viewLocationOnMap(context),
            child: Container(
              padding: const EdgeInsets.all(10),
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.grey.shade100,
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(
                  color: AppColors.primaryBlue.withValues(alpha: 0.3),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  SvgPicture.asset(
                    Assets.svgsLocation,
                    colorFilter: ColorFilter.mode(
                      AppColors.primaryBlue,
                      BlendMode.srcIn,
                    ),
                  ),
                  wGap10,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _formatLocation(),
                          style: CustomTextStyle.kTextStyleF14.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryBlue,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          context.tr.view_on_map,
                          style: CustomTextStyle.kTextStyleF12.copyWith(
                            fontWeight: FontWeight.w400,
                            color: AppColors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 16.r,
                    color: AppColors.primaryBlue,
                  ),
                ],
              ),
            ),
          )
        else
          Container(
            padding: const EdgeInsets.all(10),
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.grey.shade100,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Row(
              children: [
                SvgPicture.asset(
                  Assets.svgsLocation,
                ),
                wGap10,
                Expanded(
                  child: Text(
                    context.tr.location_ex,
                    overflow: TextOverflow.ellipsis,
                    style: CustomTextStyle.kTextStyleF14.copyWith(
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

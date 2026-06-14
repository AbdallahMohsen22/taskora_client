import 'package:flutter/material.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';

class AddListingHeader extends StatelessWidget {
  const AddListingHeader({
    required this.listingType,
    super.key,
  });
  final ListingType listingType;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      /*leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Transform.flip(
          flipX: Directionality.of(context) == TextDirection.ltr,
          child: SvgPicture.asset(
            'assets/svgs/navigate_back.svg',
            width: 45.w,
            height: 45.h,
          ),
        ),
      ),*/
      title: Text(
        listingType == ListingType.advertisement
            ? context.tr.add_ad
            : context.tr.add_auction,
        style: CustomTextStyle.kTextStyleF16.copyWith(
          fontWeight: FontWeight.bold,
          color: AppColors.primaryBlue,
        ),
      ),
      trailing: Text(
        context.tr.first_step,
        style: CustomTextStyle.kTextStyleF12.copyWith(
          fontWeight: FontWeight.w400,
          color: AppColors.grey,
        ),
      ),
    );
  }
}

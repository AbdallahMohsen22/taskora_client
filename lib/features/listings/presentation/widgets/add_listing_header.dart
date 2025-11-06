import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
      leading: CircleAvatar(
        backgroundColor: AppColors.grey.shade100,
        child: Center(
          child: IconButton(
            icon: Icon(Icons.arrow_back_ios,size: 20.sp),
            color: AppColors.primaryBlue,
             onPressed: () {
              Navigator.pop(context);
             },
          ),
        ),
      ),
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

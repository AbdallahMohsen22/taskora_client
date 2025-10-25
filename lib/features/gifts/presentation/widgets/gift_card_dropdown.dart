import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/gifts/data/models/get_all_gift_cards_response_model.dart';

class GiftCardDropdown extends StatelessWidget {
  final List<GiftCardData> giftCards;
  final GiftCardData? selectedCard;
  final ValueChanged<GiftCardData?> onChanged;
  final String hintText;

  const GiftCardDropdown({
    super.key,
    required this.giftCards,
    this.selectedCard,
    required this.onChanged,
    required this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.grey.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<GiftCardData>(
          value: selectedCard,
          hint: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Text(
              hintText,
              style: CustomTextStyle.kTextStyleF14.copyWith(
                color: AppColors.grey,
              ),
            ),
          ),
          isExpanded: true,
          items: giftCards.map((GiftCardData card) {
            return DropdownMenuItem<GiftCardData>(
              value: card,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Text(
                  card.title ?? 'Gift Card',
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    color: AppColors.black,
                  ),
                ),
              ),
            );
          }).toList(),
          onChanged: onChanged,
          icon: Padding(
            padding: EdgeInsets.only(right: 12.w),
            child: Icon(
              Icons.keyboard_arrow_down,
              color: AppColors.grey,
              size: 20.sp,
            ),
          ),
        ),
      ),
    );
  }
}

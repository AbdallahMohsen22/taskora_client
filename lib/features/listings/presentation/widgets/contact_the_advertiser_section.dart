import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:taskora/core/constants/api_constants.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_state.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/core/utils/intent_utils.dart';
import 'package:taskora/generated/assets.dart';

class ContactTheAdvertiserSection extends StatelessWidget {
  const ContactTheAdvertiserSection({
    super.key,
    this.phoneNumber,
    this.sellerId,
    this.productId,
    this.sellerName,
    this.sellerAvatar,
  });

  final String? phoneNumber;
  final int? sellerId;
  final int? productId;
  final String? sellerName;
  final String? sellerAvatar;

  @override
  Widget build(BuildContext context) {
    final currentUserId = context.watch<UserCubit>().state.maybeWhen(
      loaded: (user) => user.id,
      orElse: () => null,
    );

    /*if (sellerId != null && currentUserId == sellerId) {
      return const SizedBox.shrink();
    }*/

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (sellerName != null && sellerName!.isNotEmpty) ...[
          Row(
            children: [
              CircleAvatar(
                radius: 18.r,
                backgroundColor: AppColors.primaryBlue.withValues(alpha: 0.1),
                backgroundImage:
                    (sellerAvatar != null && sellerAvatar!.isNotEmpty)
                    ? CachedNetworkImageProvider(
                        sellerAvatar!.startsWith('http')
                            ? sellerAvatar!
                            : '${ApiConstants.imageUrl}$sellerAvatar',
                      )
                    : null,
                child: (sellerAvatar == null || sellerAvatar!.isEmpty)
                    ? Icon(
                        Icons.person,
                        color: AppColors.primaryBlue,
                        size: 20.sp,
                      )
                    : null,
              ),
              wGap10,
              Text(
                sellerName!,
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),
            ],
          ),
          hGap10,
        ],
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: Dimensions.p10,
            vertical: Dimensions.p12,
          ),
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.grey.shade100,
            borderRadius: BorderRadius.circular(15.r),
          ),
          child: Row(
            children: [
              Row(
                children: [
                  wGap10,
                  Text(
                    context.tr.contact_the_advertiser,
                    style: CustomTextStyle.kTextStyleF14.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Row(
                children: [
                  if (sellerId != currentUserId) ...[
                    GestureDetector(
                      onTap: () {
                        if (sellerId != null && productId != null) {
                          final currentUserId = context
                              .read<UserCubit>()
                              .state
                              .maybeWhen(
                                loaded: (user) => user.id,
                                orElse: () => null,
                              );
                          if (currentUserId == sellerId) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                duration: Duration(seconds: 2),
                                content: Text("You cannot chat with yourself."),
                              ),
                            );
                            return;
                          }
                          Navigator.pushNamed(
                            context,
                            Routes.privateChat,
                            arguments: {
                              'receiverId': sellerId,
                              'productId': productId,
                              'partnerName': sellerName,
                              'partnerAvatar': sellerAvatar,
                            },
                          );
                        }
                      },
                      child: SvgPicture.asset(
                        Assets.svgsComment,
                        colorFilter: ColorFilter.mode(
                          (sellerId != null && productId != null)
                              ? AppColors.primaryBlue
                              : AppColors.grey.shade400,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ],
                  wGap10,
                  GestureDetector(
                    onTap: phoneNumber != null && phoneNumber!.isNotEmpty
                        ? () => IntentUtils.makePhoneCall(phoneNumber!)
                        : null,
                    child: SvgPicture.asset(
                      Assets.svgsCall,
                      colorFilter: ColorFilter.mode(
                        phoneNumber != null && phoneNumber!.isNotEmpty
                            ? AppColors.primaryBlue
                            : AppColors.grey.shade400,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

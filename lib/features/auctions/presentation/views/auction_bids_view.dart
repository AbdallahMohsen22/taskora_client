import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/auctions/presentation/cubits/auction_bids_cubit.dart';
import 'package:taskora/features/auctions/presentation/cubits/auction_bids_state.dart';
import 'package:taskora/features/auctions/presentation/utils/bid_message_localizer.dart';
import 'package:toastification/toastification.dart';

class AuctionBidsView extends StatefulWidget {
  const AuctionBidsView({required this.auctionId, super.key});

  final int auctionId;

  @override
  State<AuctionBidsView> createState() => _AuctionBidsViewState();
}

class _AuctionBidsViewState extends State<AuctionBidsView> {
  final TextEditingController _amountController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          context.tr.bidding,
          style: CustomTextStyle.kTextStyleF18.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.primaryBlue,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: BlocConsumer<AuctionBidsCubit, AuctionBidsState>(
          listener: (context, state) {
            state.maybeWhen(
              error: (message) {
                context.defaultSnackBar(
                  title: context.tr.error,
                  description: message,
                  type: ToastificationType.error,
                );
              },
              orElse: () {},
            );
          },
          builder: (context, state) {
            return state.when(
              initial: () => const SizedBox.shrink(),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (message) => Center(
                child: Text(
                  message,
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    color: AppColors.error,
                  ),
                ),
              ),
              success: (bids, isPlacingBid) {
                // Determine minimum required amount
                double highestBid = 0;
                for (final bid in bids) {
                  final bidAmount =
                      double.tryParse(bid.bids_amount ?? '0') ?? 0;
                  if (bidAmount > highestBid) {
                    highestBid = bidAmount;
                  }
                }

                return Column(
                  children: [
                    Expanded(
                      child: bids.isEmpty
                          ? Center(
                              child: Text(
                                context.tr.No_results_found,
                                style: CustomTextStyle.kTextStyleF14,
                              ),
                            )
                          : ListView.builder(
                              padding: EdgeInsets.symmetric(
                                horizontal: Dimensions.p16.w,
                                vertical: 10.h,
                              ),
                              itemCount: bids.length,
                              itemBuilder: (context, index) {
                                final bid = bids[index];
                                final name = bid.user != null
                                    ? '${bid.user!.first_name} ${bid.user!.last_name}'
                                          .trim()
                                    : 'مستخدم';
                                final dateText = bid.created_at != null
                                    ? DateFormat('yyyy-MM-dd HH:mm').format(
                                        DateTime.parse(
                                          bid.created_at!,
                                        ).toLocal(),
                                      )
                                    : '';
                                final amount = bid.bids_amount?.trim();
                                final amountText =
                                    amount == null || amount.isEmpty
                                    ? '—'
                                    : '$amount ريال';

                                return Container(
                                  margin: EdgeInsets.only(bottom: 12.h),
                                  padding: EdgeInsets.all(12.w),
                                  decoration: BoxDecoration(
                                    color: AppColors.grey.shade50,
                                    borderRadius: BorderRadius.circular(12.r),
                                    border: Border.all(
                                      color: AppColors.grey.shade200,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            name,
                                            style: CustomTextStyle.kTextStyleF14
                                                .copyWith(
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColors.black,
                                                ),
                                          ),
                                          if (dateText.isNotEmpty) ...[
                                            SizedBox(height: 4.h),
                                            Text(
                                              dateText,
                                              style: CustomTextStyle
                                                  .kTextStyleF10
                                                  .copyWith(
                                                    color: AppColors.grey,
                                                  ),
                                            ),
                                          ],
                                        ],
                                      ),
                                      Text(
                                        amountText,
                                        style: CustomTextStyle.kTextStyleF14
                                            .copyWith(
                                              fontWeight: FontWeight.bold,
                                              color: AppColors.primaryBlue,
                                            ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                    ),
                    _buildInputBar(context, highestBid, isPlacingBid),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildInputBar(
    BuildContext context,
    double highestBid,
    bool isPlacingBid,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  hintText: 'أدخل قيمة المزايدة',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: BorderSide(color: AppColors.grey.shade300),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 10.h,
                  ),
                  suffixText: 'ريال',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'الرجاء إدخال قيمة المزايدة';
                  }
                  final amount = double.tryParse(value);
                  if (amount == null || amount <= highestBid) {
                    return 'يجب أن تكون المزايدة أعلى من $highestBid ريال';
                  }
                  return null;
                },
              ),
            ),
            SizedBox(width: 12.w),
            ElevatedButton(
              onPressed: isPlacingBid
                  ? null
                  : () async {
                      if (_formKey.currentState?.validate() ?? false) {
                        final amount = int.parse(_amountController.text.trim());
                        FocusScope.of(context).unfocus();
                        final response = await context
                            .read<AuctionBidsCubit>()
                            .placeBid(widget.auctionId, amount);

                        if (context.mounted) {
                          if (response.success) {
                            _amountController.clear();
                            context.defaultSnackBar(
                              title: context.tr.success,
                              description: localizeBidMessage(
                                context,
                                response.message,
                                null,
                              ),
                              type: ToastificationType.success,
                            );
                          } else {
                            context.defaultSnackBar(
                              title: context.tr.error,
                              description: localizeBidMessage(
                                context,
                                response.message,
                                response.errors,
                              ),
                              type: ToastificationType.error,
                            );
                          }
                        }
                      }
                    },
              style: ElevatedButton.styleFrom(
                minimumSize: Size.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              ),
              child: isPlacingBid
                  ? SizedBox(
                      width: 20.w,
                      height: 20.w,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.white,
                      ),
                    )
                  : Text(context.tr.bidding),
            ),
          ],
        ),
      ),
    );
  }
}

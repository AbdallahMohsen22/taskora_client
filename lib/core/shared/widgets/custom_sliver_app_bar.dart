import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/helpers/location_provider.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/core/shared/widgets/custom_search_text_field.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/wallet/presentation/cubits/balance_cubit.dart';
import 'package:taskora/features/wallet/presentation/cubits/balance_state.dart';
import 'package:taskora/generated/assets.dart';

class CustomSliverAppBar extends StatefulWidget {
  const CustomSliverAppBar({
    this.currentTab,
    this.onSearchChanged,
    this.searchController,
    this.searchHintText,
    this.onSearchClear,
    super.key,
  });

  final Tabs? currentTab;
  final ValueChanged<String>? onSearchChanged;
  final TextEditingController? searchController;
  final String? searchHintText;
  final VoidCallback? onSearchClear;

  @override
  State<CustomSliverAppBar> createState() => _CustomSliverAppBarState();
}

class _CustomSliverAppBarState extends State<CustomSliverAppBar> {
  late final BalanceCubit _balanceCubit;
  late final Future<String> _locationFuture;

  @override
  void initState() {
    super.initState();
    _balanceCubit = di<BalanceCubit>();
    // Fetched once per screen visit so the search field (or any other
    // in-screen setState) never re-triggers a GPS/geocoding round-trip.
    _locationFuture = LocationProvider.getLocation();
    // Load balance when widget is initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _balanceCubit.getMyBalance();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _balanceCubit,
      child: BlocBuilder<BalanceCubit, BalanceState>(
        builder: (context, balanceState) {
          final canPop = Navigator.of(context).canPop();
          return SliverAppBar(
            automaticallyImplyLeading: false,
            leading: (canPop && widget.currentTab == null)
                ? GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Transform.flip(
                      flipX: Directionality.of(context) == TextDirection.ltr,
                      child: Padding(
                        padding: EdgeInsets.all(8.r),
                        child: SvgPicture.asset(
                          'assets/svgs/navigate_back.svg',
                          width: 45.w,
                          height: 45.h,
                        ),
                      ),
                    ),
                  )
                : null,
            expandedHeight:
                showSearchTextField(widget.currentTab ?? Tabs.settings)
                ? 120.h
                : 70.h,
            backgroundColor: Colors.white,
            elevation: 1,
            title: Row(
              children: [
                SvgPicture.asset(Assets.svgsLocation),
                wGap8,
                Expanded(
                  child: FutureBuilder<String>(
                    future: _locationFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Text(
                          context.tr.loading,
                          style: CustomTextStyle.kTextStyleF12.copyWith(
                            color: AppColors.grey,
                          ),
                        );
                      } else if (snapshot.hasError) {
                        return Text(
                          context.tr.error,
                          style: CustomTextStyle.kTextStyleF12.copyWith(
                            color: AppColors.error,
                          ),
                        );
                      } else {
                        return Text(
                          snapshot.data ?? context.tr.unknown,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: CustomTextStyle.kTextStyleF12.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkGrey,
                          ),
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
            actions: [
              Padding(
                padding: EdgeInsets.all(8.r),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        //context.pushNamed(Routes.chargeBalanceView);
                      },
                      child: SvgPicture.asset(Assets.svgsCart),
                    ),
                    wGap10,
                    Builder(
                      builder: (context) {
                        var balanceText = '0.00';

                        if (balanceState is BalanceSuccess) {
                          balanceText = balanceState.balanceData.balance;
                        } else if (balanceState is BalanceLoading) {
                          balanceText = context.tr.loading;
                        } else if (balanceState is BalanceError) {
                          balanceText = '0.00';
                        }

                        return Container(
                          height: 27.h,
                          padding: EdgeInsets.symmetric(horizontal: 6.w),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.grey.withValues(alpha: 0.5),
                            ),
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                Assets.svgsWallet,
                                height: 16.h,
                                width: 22.w,
                                colorFilter: const ColorFilter.mode(
                                  AppColors.grey,
                                  BlendMode.srcIn,
                                ),
                              ),
                              wGap8,
                              Text(
                                balanceText,
                                style: CustomTextStyle.kTextStyleF10.copyWith(
                                  color: AppColors.grey,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              wGap8,
                              SvgPicture.asset(
                                Assets.svgsRiyal,
                                height: 16.h,
                                width: 14.w,
                                colorFilter: const ColorFilter.mode(
                                  AppColors.grey,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
            flexibleSpace:
                showSearchTextField(widget.currentTab ?? Tabs.settings)
                ? FlexibleSpaceBar(
                    background: Padding(
                      padding: EdgeInsets.only(top: 60.h),
                      child: CustomSearchTextField(
                        onChanged: widget.onSearchChanged,
                        controller: widget.searchController,
                        hintText: widget.searchHintText,
                        onClear: widget.onSearchClear,
                      ),
                    ),
                  )
                : null,
          );
        },
      ),
    );
  }
}

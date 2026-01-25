import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/helpers/location_provider.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/main/home/presentation/cubits/categories_cubit.dart';
import 'package:taskora/features/main/home/presentation/cubits/categories_state.dart';
import 'package:taskora/features/main/home/presentation/widgets/carousel_service_widget.dart';
import 'package:taskora/features/main/home/presentation/widgets/category_item.dart';
import 'package:taskora/features/sliders/presentation/cubits/sliders_cubit.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => CategoriesCubit()..getCategories(),
        ),
        BlocProvider(
          create: (context) => di<SlidersCubit>()..getSliders(),
        ),
      ],
      child: SafeArea(
        child: Scaffold(
          body: Builder(
            builder: (builderContext) {
              return RefreshIndicator(
                onRefresh: () async {
                  // Refresh both categories and sliders
                  await Future.wait([
                    builderContext.read<CategoriesCubit>().getCategories(),
                    builderContext.read<SlidersCubit>().getSliders(),
                  ]);
                },
                child: CustomScrollView(
                  slivers: [
                    CustomSliverAppBar(
                      locationFuture: LocationProvider.getLocation(),
                      currentTab: Tabs.home,
                    ),
                    SliverToBoxAdapter(child: hGap20),

                    BlocBuilder<CategoriesCubit, CategoriesState>(
                      builder: (context, state) {
                        if (state is CategoriesLoading) {
                          return SliverToBoxAdapter(
                            child: Center(
                              child: Padding(
                                padding: EdgeInsets.all(20.h),
                                child: const CircularProgressIndicator(),
                              ),
                            ),
                          );
                        }

                        if (state is CategoriesError) {
                          return SliverToBoxAdapter(
                            child: Center(
                              child: Padding(
                                padding: EdgeInsets.all(20.h),
                                child: Column(
                                  children: [
                                    Icon(
                                      Icons.error_outline,
                                      size: 48.sp,
                                      color: AppColors.grey,
                                    ),
                                    hGap16,
                                    Text(
                                      state.message,
                                      style: CustomTextStyle.kTextStyleF14
                                          .copyWith(
                                            color: AppColors.grey,
                                          ),
                                      textAlign: TextAlign.center,
                                    ),
                                    hGap16,
                                    ElevatedButton(
                                      onPressed: () {
                                        context
                                            .read<CategoriesCubit>()
                                            .getCategories();
                                      },
                                      child: const Text('Retry'),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }

                        if (state is CategoriesLoaded &&
                            state.categories.isNotEmpty) {
                          return SliverToBoxAdapter(
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: Dimensions.p16.w,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  hGap40,
                                  Text(
                                    context.tr.services_taskora,
                                    style: CustomTextStyle.kTextStyleF16
                                        .copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                  ),
                                  hGap8,
                                  Text(
                                    context.tr.services_subtitle,
                                    style: CustomTextStyle.kTextStyleF12
                                        .copyWith(
                                          color: AppColors.grey.withValues(
                                            alpha: 0.8,
                                          ),
                                        ),
                                  ),
                                  hGap20,
                                  Wrap(
                                    spacing: 12.w,
                                    runSpacing: 14.h,
                                    children: state.categories.map((category) {
                                      final itemWidth =
                                          (MediaQuery.of(context).size.width -
                                              150.w) /
                                          3;
                                      return CategoryItemWidget(
                                        category: category,
                                        width: itemWidth,
                                      );
                                    }).toList(),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }

                        return const SliverToBoxAdapter(
                          child: SizedBox.shrink(),
                        );
                      },
                    ),

                    SliverToBoxAdapter(child: hGap30),

                    // Carousel Section
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: Dimensions.p16.w,
                        ),
                        child: const CarouselServiceWidget(),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

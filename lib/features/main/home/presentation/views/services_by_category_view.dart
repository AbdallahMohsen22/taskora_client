import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:taskora/core/shared/cubits/language_cubit/language_cubit.dart';
import 'package:taskora/core/shared/cubits/language_cubit/language_state.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/main/home/data/models/categories_response_model.dart';
import 'package:taskora/features/main/home/presentation/cubits/categories_cubit.dart';
import 'package:taskora/features/main/home/presentation/cubits/categories_state.dart';
import 'package:taskora/features/main/home/presentation/widgets/service_by_category_item.dart';

class ServicesByCategoryView extends StatefulWidget {
  const ServicesByCategoryView({super.key});

  @override
  State<ServicesByCategoryView> createState() => _ServicesByCategoryViewState();
}

class _ServicesByCategoryViewState extends State<ServicesByCategoryView> {
  late CategoryItem category;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    category = ModalRoute.of(context)!.settings.arguments! as CategoryItem;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CategoriesCubit>().getServicesByCategoryId(category.id!);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: Colors.white,
              elevation: 1,
              leading: GestureDetector(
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
              ),
              title: BlocBuilder<LanguageCubit, LanguageState>(
                builder: (context, languageState) {
                  final isArabic = languageState.locale.languageCode == 'ar';
                  return Text(
                    isArabic
                        ? (category.nameAr ?? '')
                        : (category.nameEn ?? ''),
                    style: CustomTextStyle.kTextStyleF18.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.black,
                    ),
                  );
                },
              ),
            ),
            SliverToBoxAdapter(child: hGap20),
            BlocBuilder<CategoriesCubit, CategoriesState>(
              builder: (context, state) {
                if (state is ServicesByCategoryLoading) {
                  return SliverToBoxAdapter(
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.all(20.h),
                        child: const CircularProgressIndicator(),
                      ),
                    ),
                  );
                }

                if (state is ServicesByCategoryError) {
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
                              style: CustomTextStyle.kTextStyleF14.copyWith(
                                color: AppColors.grey,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            hGap16,
                            ElevatedButton(
                              onPressed: () {
                                context
                                    .read<CategoriesCubit>()
                                    .getServicesByCategoryId(category.id!);
                              },
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }

                if (state is ServicesByCategoryLoaded) {
                  if (state.services.isEmpty) {
                    return SliverToBoxAdapter(
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.all(20.h),
                          child: Column(
                            children: [
                              Icon(
                                Icons.category_outlined,
                                size: 48.sp,
                                color: AppColors.grey,
                              ),
                              hGap16,
                              Text(
                                'No services available',
                                style: CustomTextStyle.kTextStyleF14.copyWith(
                                  color: AppColors.grey,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }

                  return SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: Dimensions.p16.w),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final service = state.services[index];
                          return Padding(
                            padding: EdgeInsets.only(bottom: 12.h),
                            child: ServiceByCategoryItem(service: service),
                          );
                        },
                        childCount: state.services.length,
                      ),
                    ),
                  );
                }

                return const SliverToBoxAdapter(child: SizedBox.shrink());
              },
            ),
          ],
        ),
      ),
    );
  }
}

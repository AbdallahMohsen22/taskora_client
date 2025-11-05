import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/config/service_tabs_configs.dart';
import 'package:taskora/core/extensions/localization_extension.dart';
import 'package:taskora/core/helpers/location_provider.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/main/home/data/models/technical_service_model.dart';
import 'package:taskora/features/main/home/data/models/categories_response_model.dart';
import 'package:taskora/features/main/home/presentation/cubits/categories_cubit.dart';
import 'package:taskora/features/main/home/presentation/cubits/categories_state.dart';
import 'package:taskora/features/main/home/presentation/widgets/carousel_service_widget.dart';
import 'package:taskora/features/services/presentation/widgets/service_list_item.dart';

class ServicesPage extends StatefulWidget {
  const ServicesPage({this.category, this.technicalService, super.key});
  final CategoryItem? category;
  final TechnicalServiceModel? technicalService;

  @override
  State<ServicesPage> createState() => _ServicesPageState();
}

class _ServicesPageState extends State<ServicesPage>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;
  late List<String> tabsKeys;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (widget.category != null) {
      // Navigation from category item
      tabsKeys = ["tabs.default"]; // Single tab for category services
    } else if (widget.technicalService != null) {
      // Navigation from technical service
      final serviceId = widget.technicalService!.id;
      tabsKeys = serviceTabsConfig[serviceId] ?? ["tabs.default"];
    } else {
      // Fallback
      tabsKeys = ["tabs.default"];
    }

    _tabController ??= TabController(
      length: tabsKeys.length,
      vsync: this,
    );
  }

  @override
  void initState() {
    super.initState();
    if (widget.category != null && widget.category!.id != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<CategoriesCubit>().getServicesByCategoryId(
          widget.category!.id!,
        );
      });
    }
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            CustomSliverAppBar(
              locationFuture: LocationProvider.getLocation(),
            ),
            SliverToBoxAdapter(child: hGap20),

            SliverToBoxAdapter(
              child: Center(
                child: Text(
                  context.tr.choose_service,
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),

            SliverToBoxAdapter(child: hGap20),

            // Only show tabs for technical services, not for category services
            if (widget.technicalService != null)
              SliverToBoxAdapter(
                child: TabBar(
                  labelPadding: EdgeInsetsDirectional.only(
                    start: 10.w,
                    end: 5.w,
                  ),
                  controller: _tabController,
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  overlayColor: WidgetStateColor.transparent,
                  dividerColor: Colors.transparent,
                  indicatorColor: Colors.transparent,
                  onTap: (_) => setState(() {}),
                  tabs: List.generate(tabsKeys.length, (index) {
                    final isSelected = _tabController!.index == index;
                    final key = tabsKeys[index];
                    return Container(
                      margin: EdgeInsets.only(right: 8.w),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primaryBlue
                            : AppColors.white,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: isSelected
                              ? Colors.transparent
                              : AppColors.grey.shade400,
                        ),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: Dimensions.p12.w,
                        vertical: Dimensions.p8.h,
                      ),
                      child: Text(
                        translateServiceKey(context, key),
                        style: CustomTextStyle.kTextStyleF12.copyWith(
                          fontWeight: FontWeight.w600,
                          color: isSelected ? AppColors.white : AppColors.grey,
                        ),
                      ),
                    );
                  }),
                ),
              ),
            SliverToBoxAdapter(child: hGap20),
          ],
          body: widget.category != null
              ? _buildCategoryServicesBody()
              : _buildTechnicalServicesBody(),
        ),
      ),
    );
  }

  Widget _buildCategoryServicesBody() {
    // Check if category ID is null
    if (widget.category?.id == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 48.sp,
              color: AppColors.grey,
            ),
            hGap16,
            Text(
              'Category ID is missing',
              style: CustomTextStyle.kTextStyleF14.copyWith(
                color: AppColors.grey,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return BlocBuilder<CategoriesCubit, CategoriesState>(
      builder: (context, state) {
        if (state is ServicesByCategoryLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (state is ServicesByCategoryError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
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
                    if (widget.category?.id != null) {
                      context.read<CategoriesCubit>().getServicesByCategoryId(
                        widget.category!.id!,
                      );
                    }
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        if (state is ServicesByCategoryLoaded) {
          if (state.services.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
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
            );
          }

          return ListView(
            padding: EdgeInsets.all(16.w),
            children: [
              ...state.services.map(
                (service) {
                  // Convert ServiceItemModel to Map<String, String> format
                  final isArabic =
                      Localizations.localeOf(context).languageCode == 'ar';
                  final serviceMap = <String, String>{
                    'title': isArabic
                        ? (service.nameAr ?? service.nameEn ?? '')
                        : (service.nameEn ?? service.nameAr ?? ''),
                    'price': service.price ?? '0',
                  };
                  return ServiceListItem(
                    item: serviceMap,
                    serviceId: service.id,
                  );
                },
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  vertical: 12.h,
                  horizontal: 0.w,
                ),
                child: const CarouselServiceWidget(),
              ),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildTechnicalServicesBody() {
    return TabBarView(
      physics: const NeverScrollableScrollPhysics(),
      controller: _tabController,
      children: tabsKeys.map((key) {
        final items = serviceItems[key] ?? [];
        return ListView.separated(
          padding: EdgeInsets.all(12.w),
          itemCount: items.length + 1,
          separatorBuilder: (_, __) => SizedBox(height: 10.h),
          itemBuilder: (context, index) {
            if (index < items.length) {
              final item = items[index];
              return ServiceListItem(
                item: item,
                serviceId: null, // Technical services don't have service IDs
              );
            } else {
              return Padding(
                padding: EdgeInsets.symmetric(
                  vertical: 12.h,
                  horizontal: 12.w,
                ),
                child: const CarouselServiceWidget(),
              );
            }
          },
        );
      }).toList(),
    );
  }
}

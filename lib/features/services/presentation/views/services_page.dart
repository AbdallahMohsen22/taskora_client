import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/config/service_tabs_configs.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/extensions/localization_extension.dart';
import 'package:taskora/core/helpers/location_provider.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/features/main/home/data/models/categories_response_model.dart';
import 'package:taskora/features/main/home/data/models/technical_service_model.dart';
import 'package:taskora/features/main/home/data/repositories/categories_repository.dart';
import 'package:taskora/features/main/home/presentation/cubits/categories_cubit.dart';
import 'package:taskora/features/main/home/presentation/cubits/categories_state.dart';
import 'package:taskora/features/main/home/presentation/widgets/carousel_service_widget.dart';
import 'package:taskora/features/services/data/models/get_service_types_response_model.dart';
import 'package:taskora/features/services/presentation/cubits/service_types_cubit.dart';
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

  // Service type filtering
  late final ServiceTypesCubit _serviceTypesCubit;
  int? _selectedServiceTypeId; // null = "All"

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
    _serviceTypesCubit = ServiceTypesCubit(di<CategoriesRepository>());

    if (widget.category != null && widget.category!.id != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<CategoriesCubit>().getServicesByCategoryId(
          widget.category!.id!,
        );
        // Load service types for this category
        _serviceTypesCubit.getServiceTypes(widget.category!.id!);
      });
    }
  }

  @override
  void dispose() {
    _tabController?.dispose();
    _serviceTypesCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _serviceTypesCubit,
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              NestedScrollView(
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

                  // Categories/ServiceTypes Row
                  if (widget.technicalService != null ||
                      widget.category != null)
                    SliverToBoxAdapter(
                      child: _buildCategoriesList(),
                    ),
                  SliverToBoxAdapter(child: hGap20),
                ],
                body: widget.category != null
                    ? _buildCategoryServicesBody()
                    : _buildTechnicalServicesBody(),
              ),
              _buildViewCartButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoriesList() {
    return SizedBox(
      height: 45.h,
      child: BlocBuilder<ServiceTypesCubit, ServiceTypesState>(
        builder: (context, typesState) {
          final serviceTypes = typesState is ServiceTypesLoadedState
              ? typesState.serviceTypes
              : <ServiceTypeItem>[];

          return ListView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              // Search Icon
              _buildSearchIcon(),
              wGap10,

              // Service Type chips (only for category-based navigation)
              if (widget.category != null && serviceTypes.isNotEmpty) ...[
                // "All" chip
                _buildServiceTypeChip(
                  label: _allLabel(),
                  isSelected: _selectedServiceTypeId == null,
                  onTap: () => setState(() => _selectedServiceTypeId = null),
                ),
                // Dynamic type chips
                ...serviceTypes.map((type) {
                  final isArabic =
                      Localizations.localeOf(context).languageCode == 'ar';
                  final label =
                      isArabic ? (type.nameAr ?? '') : (type.nameEn ?? '');
                  return _buildServiceTypeChip(
                    label: label,
                    isSelected: _selectedServiceTypeId == type.id,
                    onTap: () =>
                        setState(() => _selectedServiceTypeId = type.id),
                  );
                }),
              ],

              // Technical service tabs (unchanged)
              if (widget.technicalService != null)
                ...List.generate(tabsKeys.length, (index) {
                  final isSelected = _tabController!.index == index;
                  final key = tabsKeys[index];
                  return _buildCategoryChip(
                    label: translateServiceKey(context, key),
                    isSelected: isSelected,
                    onTap: () {
                      _tabController!.index = index;
                      setState(() {});
                    },
                  );
                }),
            ],
          );
        },
      ),
    );
  }

  String _allLabel() {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return isArabic ? 'الكل' : 'All';
  }

  Widget _buildSearchIcon() {
    return Container(
      width: 45.w,
      height: 45.h,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.grey.shade300),
      ),
      child: IconButton(
        icon: const Icon(Icons.search, color: AppColors.black),
        onPressed: () {
          context.pushNamed(Routes.search);
        },
      ),
    );
  }

  Widget _buildServiceTypeChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: EdgeInsets.only(right: 8.w),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryBlue : AppColors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color:
                isSelected ? AppColors.primaryBlue : AppColors.grey.shade300,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.primaryBlue.withValues(alpha: 0.25),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ]
              : [],
        ),
        child: Text(
          label,
          style: CustomTextStyle.kTextStyleF12.copyWith(
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            color: isSelected ? AppColors.white : AppColors.grey,
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(right: 8.w),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryBlue : AppColors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? Colors.transparent : AppColors.grey.shade300,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Example icon - could be improved with dynamic icons
            if (isSelected)
              Icon(Icons.ac_unit, size: 16.sp, color: AppColors.white),
            if (isSelected) wGap8,
            Text(
              label,
              style: CustomTextStyle.kTextStyleF12.copyWith(
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? AppColors.white : AppColors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildViewCartButton() {
    return BlocBuilder<CartCubit, CartState>(
      builder: (context, state) {
        if (state.totalItems == 0) return const SizedBox.shrink();

        return Positioned(
          bottom: 20.h,
          left: 16.w,
          right: 16.w,
          child: GestureDetector(
            onTap: () {
              context.pushNamed(Routes.cart);
            },
            child: Container(
              height: 54.h,
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              decoration: BoxDecoration(
                color: AppColors.primaryBlue,
                borderRadius: BorderRadius.circular(25.r),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryBlue.withValues(alpha: 0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${state.totalItems} ${context.tr.services}",
                        style: CustomTextStyle.kTextStyleF12.copyWith(
                          color: AppColors.white.withValues(alpha: 0.8),
                        ),
                      ),
                      Text(
                        "${state.totalPrice.toStringAsFixed(2)} ﷼",
                        style: CustomTextStyle.kTextStyleF16.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    "عرض السلة",
                    style: CustomTextStyle.kTextStyleF16.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  wGap8,
                  const Icon(
                    Icons.shopping_cart_outlined,
                    color: AppColors.white,
                  ),
                ],
              ),
            ),
          ),
        );
      },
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
          final isArabic =
              Localizations.localeOf(context).languageCode == 'ar';

          // Filter services by selected type if any
          final services = _selectedServiceTypeId == null
              ? state.services
              : state.services
                    .where(
                      (s) => s.serviceTypeId == _selectedServiceTypeId,
                    )
                    .toList();

          if (services.isEmpty) {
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
              ...services.map(
                (service) {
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

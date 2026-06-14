import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/search/presentation/cubits/search_cubit.dart';
import 'package:taskora/features/search/presentation/cubits/search_state.dart';
import 'package:taskora/features/search/presentation/widgets/service_search_item.dart';
import 'package:taskora/generated/assets.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Load services when screen is initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SearchCubit>().loadServices();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    context.read<SearchCubit>().searchServices(query);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr.search),
        leading: GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Transform.flip(
            flipX: Directionality.of(context) == TextDirection.ltr,
            child: SvgPicture.asset(
              'assets/svgs/navigate_back.svg',
              width: 45.w,
              height: 45.h,
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          // Search Text Field
          Padding(
            padding: EdgeInsets.all(Dimensions.p16.r),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: context.tr.search,
                prefixIcon: Padding(
                  padding: EdgeInsets.all(12.r),
                  child: SvgPicture.asset(
                    Assets.svgsSearch,
                    height: 20.h,
                    width: 20.w,
                    colorFilter: ColorFilter.mode(
                      AppColors.grey.withValues(alpha: 0.7),
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                suffixIcon: ValueListenableBuilder<TextEditingValue>(
                  valueListenable: _searchController,
                  builder: (context, value, child) {
                    return value.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              context.read<SearchCubit>().clearSearch();
                            },
                          )
                        : const SizedBox.shrink();
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: AppColors.grey.shade300),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: AppColors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: const BorderSide(color: AppColors.primaryBlue),
                ),
              ),
            ),
          ),
          // Results
          Expanded(
            child: BlocBuilder<SearchCubit, SearchState>(
              builder: (context, state) {
                return state.when(
                  initial: () => Center(
                    child: Text(
                      context.tr.search,
                      style: CustomTextStyle.kTextStyleF14.copyWith(
                        color: AppColors.grey.shade600,
                      ),
                    ),
                  ),
                  loading: () => const Center(
                    child: CircularProgressIndicator(),
                  ),
                  success: (services) {
                    if (services.isEmpty) {
                      return Center(
                        child: Text(
                          'No services found',
                          style: CustomTextStyle.kTextStyleF14.copyWith(
                            color: AppColors.grey.shade600,
                          ),
                        ),
                      );
                    }
                    return ListView.builder(
                      padding: EdgeInsets.symmetric(
                        horizontal: Dimensions.p16.w,
                      ),
                      itemCount: services.length,
                      itemBuilder: (context, index) {
                        return ServiceSearchItem(
                          service: services[index],
                        );
                      },
                    );
                  },
                  searchResults: (filteredServices) {
                    return ListView.builder(
                      padding: EdgeInsets.symmetric(
                        horizontal: Dimensions.p16.w,
                      ),
                      itemCount: filteredServices.length,
                      itemBuilder: (context, index) {
                        return ServiceSearchItem(
                          service: filteredServices[index],
                        );
                      },
                    );
                  },
                  empty: () => Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64.sp,
                          color: AppColors.grey.shade400,
                        ),
                        hGap16,
                        Text(
                          'No results found',
                          style: CustomTextStyle.kTextStyleF14.copyWith(
                            color: AppColors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  error: (message) => Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 64.sp,
                          color: AppColors.error,
                        ),
                        hGap16,
                        Text(
                          message,
                          style: CustomTextStyle.kTextStyleF14.copyWith(
                            color: AppColors.error,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        hGap16,
                        ElevatedButton(
                          onPressed: () {
                            context.read<SearchCubit>().loadServices();
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

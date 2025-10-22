import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/packages/presentation/cubits/packages_cubit.dart';
import 'package:taskora/features/packages/presentation/cubits/packages_state.dart';
import 'package:taskora/features/packages/presentation/widgets/package_card.dart';

class PackagesListView extends StatelessWidget {
  const PackagesListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<PackagesCubit>()..loadPackages(),
      child: BlocBuilder<PackagesCubit, PackagesState>(
        builder: (context, state) {
          return SizedBox(
            height: 420.h,
            child: state.when(
              initial: _buildLoadingWidget,
              loading: _buildLoadingWidget,
              success: _buildPackagesList,
              empty: _buildEmptyWidget,
              error: _buildErrorWidget,
            ),
          );
        },
      ),
    );
  }

  Widget _buildLoadingWidget() {
    return const Center(
      child: CircularProgressIndicator(
        color: AppColors.primaryBlue,
      ),
    );
  }

  Widget _buildPackagesList(List packages) {
    if (packages.isEmpty) {
      return _buildEmptyWidget();
    }

    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: packages.length,
      itemBuilder: (context, index) {
        return PackageCard(package: packages[index]);
      },
    );
  }

  Widget _buildEmptyWidget() {
    return Center(
      child: Text(
        'No packages available',
        style: CustomTextStyle.kTextStyleF16.copyWith(
          color: AppColors.primaryBlue,
        ),
      ),
    );
  }

  Widget _buildErrorWidget(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Failed to load packages',
            style: CustomTextStyle.kTextStyleF16.copyWith(
              color: AppColors.primaryBlue,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: CustomTextStyle.kTextStyleF12.copyWith(
              color: AppColors.grey,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

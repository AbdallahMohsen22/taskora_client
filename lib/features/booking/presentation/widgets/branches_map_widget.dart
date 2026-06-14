import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:taskora/core/constants/maps_constants.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/booking/data/models/get_branches_response_model.dart';
import 'package:taskora/features/booking/presentation/cubits/branches_cubit.dart';
import 'package:taskora/features/booking/presentation/cubits/branches_state.dart';

class BranchesMapWidget extends StatefulWidget {
  const BranchesMapWidget({
    required this.onBranchSelected,
    super.key,
  });

  final ValueChanged<BranchData?> onBranchSelected;

  @override
  State<BranchesMapWidget> createState() => _BranchesMapWidgetState();
}

class _BranchesMapWidgetState extends State<BranchesMapWidget> {
  GoogleMapController? _mapController;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BranchesCubit, BranchesState>(
      listener: (context, state) {
        if (state is BranchesLoaded) {
          final selectedBranch = state.branches.firstWhere(
            (b) => b.id == state.selectedBranchId,
            orElse: () => BranchData(),
          );
          if (selectedBranch.id != null) {
            widget.onBranchSelected(selectedBranch);
            // Move camera to selected branch
            if (_mapController != null &&
                selectedBranch.location?.lat != null &&
                selectedBranch.location?.lng != null) {
              _mapController!.animateCamera(
                CameraUpdate.newLatLngZoom(
                  LatLng(
                    selectedBranch.location!.lat!,
                    selectedBranch.location!.lng!,
                  ),
                  14,
                ),
              );
            }
          } else {
            widget.onBranchSelected(null);
          }
        }
      },
      builder: (context, state) {
        if (state is BranchesLoading) {
          return SizedBox(
            height: 300.h,
            child: const Center(
              child: CircularProgressIndicator(
                color: AppColors.primary,
              ),
            ),
          );
        }

        if (state is BranchesError) {
          return SizedBox(
            height: 300.h,
            child: Center(
              child: Text(
                state.message,
                style: const TextStyle(color: AppColors.error),
              ),
            ),
          );
        }

        if (state is BranchesLoaded) {
          final isArabic = Localizations.localeOf(context).languageCode == 'ar';
          final markers = state.branches.map((branch) {
            final isSelected = branch.id == state.selectedBranchId;
            final lat = branch.location?.lat ?? 0.0;
            final lng = branch.location?.lng ?? 0.0;
            final name = isArabic
                ? (branch.nameAr ?? branch.nameEn ?? '')
                : (branch.nameEn ?? branch.nameAr ?? '');

            return Marker(
              markerId: MarkerId(branch.id.toString()),
              position: LatLng(lat, lng),
              icon: BitmapDescriptor.defaultMarkerWithHue(
                isSelected
                    ? BitmapDescriptor.hueRed
                    : BitmapDescriptor.hueAzure,
              ),
              infoWindow: InfoWindow(
                title: name,
                snippet: isArabic
                    ? (branch.district?.nameAr ?? '')
                    : (branch.district?.nameEn ?? ''),
              ),
              onTap: () {
                if (branch.id != null) {
                  context.read<BranchesCubit>().selectBranch(branch.id!);
                }
              },
            );
          }).toSet();

          // Get selected branch details to display below map
          final selectedBranch = state.branches.firstWhere(
            (b) => b.id == state.selectedBranchId,
            orElse: () => BranchData(),
          );

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 300.h,
                width: double.infinity,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: GoogleMap(
                    markers: markers,
                    onMapCreated: (controller) {
                      _mapController = controller;
                      // Zoom to first branch or selected branch
                      final branchToFocus = selectedBranch.id != null
                          ? selectedBranch
                          : (state.branches.isNotEmpty
                              ? state.branches.first
                              : null);

                      if (branchToFocus != null &&
                          branchToFocus.location?.lat != null &&
                          branchToFocus.location?.lng != null) {
                        _mapController!.animateCamera(
                          CameraUpdate.newLatLngZoom(
                            LatLng(
                              branchToFocus.location!.lat!,
                              branchToFocus.location!.lng!,
                            ),
                            11,
                          ),
                        );
                      }
                    },
                    zoomControlsEnabled: true,
                    myLocationEnabled: true,
                    myLocationButtonEnabled: true,
                    initialCameraPosition: MapsConstants.ksaPosition,
                    gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
                      const Factory<OneSequenceGestureRecognizer>(
                        EagerGestureRecognizer.new,
                      ),
                    }.toSet(),
                  ),
                ),
              ),
              if (selectedBranch.id != null) ...[
                SizedBox(height: 16.h),
                Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    color: AppColors.grey.shade100,
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(color: AppColors.grey.shade300),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.store, color: AppColors.primary),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              isArabic
                                  ? (selectedBranch.nameAr ??
                                      selectedBranch.nameEn ??
                                      '')
                                  : (selectedBranch.nameEn ??
                                      selectedBranch.nameAr ??
                                      ''),
                              style: CustomTextStyle.kTextStyleF14.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.darkGrey,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              '${context.tr.address}: ${isArabic ? (selectedBranch.district?.nameAr ?? '') : (selectedBranch.district?.nameEn ?? '')}, ${isArabic ? (selectedBranch.city?.nameAr ?? '') : (selectedBranch.city?.nameEn ?? '')}',
                              style: CustomTextStyle.kTextStyleF12.copyWith(
                                color: AppColors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ] else ...[
                SizedBox(height: 16.h),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    color: AppColors.error.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(color: AppColors.error.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline, color: AppColors.error),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Text(
                          context.tr.please_select_branch,
                          style: CustomTextStyle.kTextStyleF12.copyWith(
                            color: AppColors.error,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}

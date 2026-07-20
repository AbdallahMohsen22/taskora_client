import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/main/home/presentation/cubits/categories_cubit.dart';
import 'package:taskora/features/main/home/presentation/cubits/categories_state.dart';

class ListingFilterBottomSheet extends StatefulWidget {
  final int? initialMinPrice;
  final int? initialMaxPrice;
  final int? initialCategoryId;
  final String? initialAuctionStatus;
  final bool showAuctionStatusFilter;
  final Function(
    int? minPrice,
    int? maxPrice,
    int? categoryId,
    String? auctionStatus,
  )
  onApply;

  const ListingFilterBottomSheet({
    super.key,
    this.initialMinPrice,
    this.initialMaxPrice,
    this.initialCategoryId,
    this.initialAuctionStatus,
    this.showAuctionStatusFilter = false,
    required this.onApply,
  });

  @override
  State<ListingFilterBottomSheet> createState() =>
      _ListingFilterBottomSheetState();
}

class _ListingFilterBottomSheetState extends State<ListingFilterBottomSheet> {
  late RangeValues _priceRange;
  int? _selectedCategoryId;
  String? _selectedAuctionStatus;

  @override
  void initState() {
    super.initState();
    _priceRange = RangeValues(
      (widget.initialMinPrice ?? 0).toDouble(),
      (widget.initialMaxPrice ?? 500000).toDouble(),
    );
    _selectedCategoryId = widget.initialCategoryId;
    _selectedAuctionStatus = widget.initialAuctionStatus;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Dimensions.p16.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.tr.filter,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          hGap20,
          Text(
            context.tr.price_range,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          hGap10,
          RangeSlider(
            values: _priceRange,
            min: 0,
            max: 1000000,
            divisions: 100,
            labels: RangeLabels(
              _priceRange.start.round().toString(),
              _priceRange.end.round().toString(),
            ),
            activeColor: AppColors.primary,
            onChanged: (values) {
              setState(() {
                _priceRange = values;
              });
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${_priceRange.start.round()} ${context.tr.sr}'),
              Text('${_priceRange.end.round()} ${context.tr.sr}'),
            ],
          ),
          hGap20,
          Text(
            context.tr.categories,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          hGap10,
          BlocBuilder<CategoriesCubit, CategoriesState>(
            builder: (context, state) {
              if (state is CategoriesLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is CategoriesLoaded) {
                final isArabic =
                    Localizations.localeOf(context).languageCode == 'ar';
                return Wrap(
                  spacing: 10.w,
                  children: state.categories.map((category) {
                    final isSelected = _selectedCategoryId == category.id;
                    final name = isArabic
                        ? (category.nameAr ?? category.nameEn ?? '')
                        : (category.nameEn ?? category.nameAr ?? '');

                    return FilterChip(
                      label: Text(name),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            _selectedCategoryId = category.id;
                          } else {
                            _selectedCategoryId = null;
                          }
                        });
                      },
                      selectedColor: AppColors.primary.withOpacity(0.2),
                      checkmarkColor: AppColors.primary,
                    );
                  }).toList(),
                );
              }
              return const SizedBox.shrink();
            },
          ),
          if (widget.showAuctionStatusFilter) ...[
            hGap20,
            Text(
              Localizations.localeOf(context).languageCode == 'ar'
                  ? 'فترة المزاد'
                  : 'Auction Period',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            hGap10,
            Wrap(
              spacing: 10.w,
              children:
                  [
                    {'key': 'upcoming', 'en': 'Upcoming', 'ar': 'قادم'},
                    {'key': 'active', 'en': 'Active', 'ar': 'جاري'},
                    {'key': 'ended', 'en': 'Ended', 'ar': 'منتهي'},
                  ].map((opt) {
                    final isSelected = _selectedAuctionStatus == opt['key'];
                    final isArabic =
                        Localizations.localeOf(context).languageCode == 'ar';
                    final label = isArabic ? opt['ar']! : opt['en']!;

                    return FilterChip(
                      label: Text(label),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            _selectedAuctionStatus = opt['key'];
                          } else {
                            _selectedAuctionStatus = null;
                          }
                        });
                      },
                      selectedColor: AppColors.primary.withOpacity(0.2),
                      checkmarkColor: AppColors.primary,
                    );
                  }).toList(),
            ),
          ],
          hGap30,
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                widget.onApply(
                  _priceRange.start.round(),
                  _priceRange.end.round(),
                  _selectedCategoryId,
                  _selectedAuctionStatus,
                );
                Navigator.pop(context);
              },
              child: Text(context.tr.apply),
            ),
          ),
          hGap10,
        ],
      ),
    );
  }
}

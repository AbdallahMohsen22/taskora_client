import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/features/auctions/data/models/one_auction_details_response_model.dart';

class AuctionVehicleDetails extends StatelessWidget {
  const AuctionVehicleDetails({required this.details, super.key});

  final AuctionDetailsData details;

  String _fuel(BuildContext context) =>
      switch (details.fuelType?.toLowerCase()) {
        'gasoline' || 'petrol' => context.tr.fuel_type_gasoline,
        'diesel' => context.tr.fuel_type_diesel,
        'electric' => context.tr.fuel_type_electric,
        'hybrid' => context.tr.fuel_type_hybrid,
        _ => details.fuelType ?? context.tr.vehicle_detail_unavailable,
      };

  String _transmission(BuildContext context) =>
      switch (details.transmission?.toLowerCase()) {
        'automatic' => context.tr.transmission_automatic,
        'manual' => context.tr.transmission_manual,
        'semi_automatic' ||
        'semi-automatic' => context.tr.transmission_semi_automatic,
        _ => details.transmission ?? context.tr.vehicle_detail_unavailable,
      };

  @override
  Widget build(BuildContext context) {
    final category = details.category;
    final isCar =
        details.categoryId == 4 ||
        category?.id == 4 ||
        category?.nameEn.trim().toLowerCase() == 'cars' ||
        category?.nameAr.trim() == 'سيارات ومركبات';
    if (!isCar) return const SizedBox.shrink();

    final number = num.tryParse(details.mileage?.replaceAll(',', '') ?? '');
    final mileage = details.mileage == null
        ? context.tr.vehicle_detail_unavailable
        : context.tr.vehicle_mileage_value(
            number == null
                ? details.mileage!
                : NumberFormat.decimalPattern(
                    Localizations.localeOf(context).toString(),
                  ).format(number),
          );
    final values = [
      (context.tr.mileage, mileage),
      (context.tr.fuel_type, _fuel(context)),
      (context.tr.transmission, _transmission(context)),
    ];

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < values.length; i++) ...[
              if (i > 0) const SizedBox(width: 8),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.grey.shade100,
                    border: Border.all(color: AppColors.grey.shade200),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text(
                        values[i].$1,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        values[i].$2,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

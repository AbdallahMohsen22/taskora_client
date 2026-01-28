import 'package:taskora/features/service_details/data/models/additional_services_response_model.dart';
import 'package:taskora/features/service_details/data/models/services_details_response_model.dart';

/// Represents a single service item for order creation
class BookingItem {
  final int serviceId;
  final String itemNumber;
  final String type;
  final Map<String, int>? quantity; // Additional services for THIS item

  const BookingItem({
    required this.serviceId,
    required this.itemNumber,
    required this.type,
    this.quantity,
  });
}

/// Data class to pass all required information from ServiceDetailsView to booking flow
class BookingData {
  // Additional services available

  const BookingData({
    required this.serviceId,
    required this.itemNumber,
    required this.type,
    this.nearestBranchId,
    this.paymentMethod,
    this.isScheduled,
    this.startDate,
    this.startTime,
    this.orderDetails,
    this.quantity,
    this.discountValue,
    this.servicesDetailsData,
    this.additionalServices = const [],
    this.items,
  });

  /// Create BookingData from ServiceDetailsView with sensible defaults
  factory BookingData.fromServiceDetails({
    required int serviceId,
    required ServicesDetailsData servicesDetailsData,
    int? nearestBranchId,
    List<AdditionalService> additionalServices = const [],
    String itemNumber = '1',
    String? type, // If not provided, will be determined from service price
    Map<String, int>?
    selectedAdditionalServices, // Map of additional service ID to quantity
  }) {
    // Determine type based on service price if not explicitly provided
    final determinedType = type ?? _determineTypeFromPrice(servicesDetailsData);

    return BookingData(
      serviceId: serviceId,
      nearestBranchId: nearestBranchId ?? servicesDetailsData.nearestBranchId,
      itemNumber: itemNumber,
      type: determinedType,
      servicesDetailsData: servicesDetailsData,
      additionalServices: additionalServices,
      quantity: selectedAdditionalServices,
    );
  }

  /// Determine type based on service price
  /// Returns "technician-pricing" if price is null, empty, or "0"
  /// Returns "pre-priced" if service has a valid price
  static String _determineTypeFromPrice(
    ServicesDetailsData servicesDetailsData,
  ) {
    final price = servicesDetailsData.serviceDetails?.price;

    // Check if price is null, empty, or "0"
    if (price == null || price.isEmpty || price == '0') {
      return 'technician-pricing';
    }

    return 'pre-priced';
  }

  final int serviceId;
  final int? nearestBranchId;
  final String itemNumber; // quantity as string
  final String type; // "pre-priced" or "technician-pricing"
  final String? paymentMethod; // "credit" or "cash" - can be null initially
  final int? isScheduled; // 0 or 1 - can be null initially
  final String? startDate; // can be null initially
  final String? startTime; // can be null initially
  final Map<String, String>? orderDetails; // can be null initially
  final Map<String, int>?
  quantity; // additional services quantity - can be null initially
  final double? discountValue; // can be null initially
  final ServicesDetailsData?
  servicesDetailsData; // Full service details for reference
  final List<AdditionalService> additionalServices;
  final List<BookingItem>? items; // For multi-order creation from cart

  /// Copy with method for updating specific fields
  BookingData copyWith({
    int? serviceId,
    int? nearestBranchId,
    String? itemNumber,
    String? type,
    String? paymentMethod,
    int? isScheduled,
    String? startDate,
    String? startTime,
    Map<String, String>? orderDetails,
    Map<String, int>? quantity,
    double? discountValue,
    ServicesDetailsData? servicesDetailsData,
    List<AdditionalService>? additionalServices,
    List<BookingItem>? items,
  }) {
    return BookingData(
      serviceId: serviceId ?? this.serviceId,
      nearestBranchId: nearestBranchId ?? this.nearestBranchId,
      itemNumber: itemNumber ?? this.itemNumber,
      type: type ?? this.type,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      isScheduled: isScheduled ?? this.isScheduled,
      startDate: startDate ?? this.startDate,
      startTime: startTime ?? this.startTime,
      orderDetails: orderDetails ?? this.orderDetails,
      quantity: quantity ?? this.quantity,
      discountValue: discountValue ?? this.discountValue,
      servicesDetailsData: servicesDetailsData ?? this.servicesDetailsData,
      additionalServices: additionalServices ?? this.additionalServices,
      items: items ?? this.items,
    );
  }

  /// Check if all required fields for order creation are filled
  bool get isReadyForOrderCreation {
    return nearestBranchId != null &&
        itemNumber.isNotEmpty &&
        type.isNotEmpty &&
        paymentMethod != null &&
        paymentMethod!.isNotEmpty &&
        isScheduled != null;
  }

  /// Get missing required fields for order creation
  List<String> get missingRequiredFields {
    final missing = <String>[];

    if (nearestBranchId == null) missing.add('Branch ID');
    if (itemNumber.isEmpty) missing.add('Item Number (quantity)');
    if (type.isEmpty) missing.add('Type');
    if (paymentMethod == null || paymentMethod!.isEmpty) {
      missing.add('Payment Method');
    }
    if (isScheduled == null) missing.add('Scheduled Status');

    // If scheduled, date and time are required
    if (isScheduled == 1) {
      if (startDate == null || startDate!.isEmpty) missing.add('Start Date');
      if (startTime == null || startTime!.isEmpty) missing.add('Start Time');
    }

    return missing;
  }

  @override
  String toString() {
    return 'BookingData(serviceId: $serviceId, nearestBranchId: $nearestBranchId, itemNumber: $itemNumber, type: $type, paymentMethod: $paymentMethod, isScheduled: $isScheduled)';
  }
}

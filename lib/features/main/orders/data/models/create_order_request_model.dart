import 'package:json_annotation/json_annotation.dart';

part 'create_order_request_model.g.dart';

@JsonSerializable(
  includeIfNull: false,
)
class CreateOrderRequestModel {

  CreateOrderRequestModel({
    required this.itemNumber,
    required this.serviceId,
    required this.paymentMethod,
    required this.isScheduled,
    required this.type, required this.nearestBranchId, this.startDate,
    this.startTime,
    this.orderDetails,
    this.quantity,
    this.discountValue,
  });

  factory CreateOrderRequestModel.fromJson(Map<String, dynamic> json) =>
      _$CreateOrderRequestModelFromJson(json);
  @JsonKey(name: 'item_number')
  final String itemNumber;
  @JsonKey(name: 'service_id')
  final int serviceId;
  @JsonKey(name: 'payment_method')
  final String paymentMethod; // "credit" or "cash"
  @JsonKey(name: 'is_scheduled')
  final int isScheduled; // 0 or 1
  @JsonKey(name: 'start_date')
  final String? startDate; // "2025-10-28" if is_scheduled == 1
  @JsonKey(name: 'start_time')
  final String? startTime; // "10:30" if is_scheduled == 1
  @JsonKey(name: 'order_details')
  final Map<String, String>? orderDetails; // attribute id as key and value
  @JsonKey(name: 'quantity')
  final Map<String, int>? quantity; // additional service id as key and quantity as value
  @JsonKey(name: 'discount_value')
  final double? discountValue; // discount value not percentage
  final String type; // "pre-priced" if service has price or "technician-pricing" if service price is determined by technician
  @JsonKey(name: 'nearest_branch_id')
  final int nearestBranchId;

  Map<String, dynamic> toJson() {
    final json = _$CreateOrderRequestModelToJson(this);

    // Remove start_date and start_time if is_scheduled is 0
    if (isScheduled == 0) {
      json.remove('start_date');
      json.remove('start_time');
    }

    // Remove quantity if null or empty (only send when additional services are selected)
    if (quantity == null || quantity!.isEmpty) {
      json.remove('quantity');
    }

    return json;
  }
}

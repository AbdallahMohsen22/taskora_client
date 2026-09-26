import 'package:json_annotation/json_annotation.dart';

part 'send_complaint_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class SendComplaintResponseModel {
  final bool? success;
  final String? message;
  final ComplaintData? data;

  SendComplaintResponseModel({this.success, this.message, this.data});

  factory SendComplaintResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SendComplaintResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SendComplaintResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ComplaintData {
  final int? id;
  final String? type;

  @JsonKey(name: 'complaint_description')
  final String? complaintDescription;

  final String? status;

  @JsonKey(name: 'user_id')
  final int? userId;

  // Sent by the backend as a string ("65"), unlike most other order_id
  // fields in this API which are ints — keep it a String here rather than
  // coercing, since it's only ever displayed, never used arithmetically.
  @JsonKey(name: 'order_id')
  final String? orderId;

  @JsonKey(name: 'complaint_number')
  final int? complaintNumber;

  @JsonKey(name: 'priority_level')
  final String? priorityLevel;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  ComplaintData({
    this.id,
    this.type,
    this.complaintDescription,
    this.status,
    this.userId,
    this.orderId,
    this.complaintNumber,
    this.priorityLevel,
    this.createdAt,
    this.updatedAt,
  });

  factory ComplaintData.fromJson(Map<String, dynamic> json) =>
      _$ComplaintDataFromJson(json);

  Map<String, dynamic> toJson() => _$ComplaintDataToJson(this);
}

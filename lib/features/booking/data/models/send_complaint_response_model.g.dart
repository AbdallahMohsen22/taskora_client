// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_complaint_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendComplaintResponseModel _$SendComplaintResponseModelFromJson(
  Map<String, dynamic> json,
) => SendComplaintResponseModel(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : ComplaintData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SendComplaintResponseModelToJson(
  SendComplaintResponseModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data?.toJson(),
};

ComplaintData _$ComplaintDataFromJson(Map<String, dynamic> json) =>
    ComplaintData(
      id: (json['id'] as num?)?.toInt(),
      type: json['type'] as String?,
      complaintDescription: json['complaint_description'] as String?,
      status: json['status'] as String?,
      userId: (json['user_id'] as num?)?.toInt(),
      orderId: json['order_id'] as String?,
      complaintNumber: (json['complaint_number'] as num?)?.toInt(),
      priorityLevel: json['priority_level'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$ComplaintDataToJson(ComplaintData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'complaint_description': instance.complaintDescription,
      'status': instance.status,
      'user_id': instance.userId,
      'order_id': instance.orderId,
      'complaint_number': instance.complaintNumber,
      'priority_level': instance.priorityLevel,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

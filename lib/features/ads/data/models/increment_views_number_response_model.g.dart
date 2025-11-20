// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'increment_views_number_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IncrementViewsNumberResponseModel _$IncrementViewsNumberResponseModelFromJson(
        Map<String, dynamic> json) =>
    IncrementViewsNumberResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : ViewsData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$IncrementViewsNumberResponseModelToJson(
        IncrementViewsNumberResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };

ViewsData _$ViewsDataFromJson(Map<String, dynamic> json) => ViewsData(
      viewsNumber: (json['views_number'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ViewsDataToJson(ViewsData instance) => <String, dynamic>{
      'views_number': instance.viewsNumber,
    };

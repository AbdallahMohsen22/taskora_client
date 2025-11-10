import 'package:json_annotation/json_annotation.dart';

part 'location_updated_request_body.g.dart';

@JsonSerializable()
class LocationUpdatedRequestBody {

  LocationUpdatedRequestBody({
    this.location,
    this.method = 'PATCH',
  });

  factory LocationUpdatedRequestBody.fromJson(Map<String, dynamic> json) =>
      _$LocationUpdatedRequestBodyFromJson(json);
  final LocationData? location;
  @JsonKey(name: '_method')
  final String? method;

  Map<String, dynamic> toJson() => _$LocationUpdatedRequestBodyToJson(this);
}

@JsonSerializable()
class LocationData {

  LocationData({
    this.lat,
    this.lng,
  });

  factory LocationData.fromJson(Map<String, dynamic> json) =>
      _$LocationDataFromJson(json);
  final double? lat;
  @JsonKey(name: 'long')
  final double? lng;

  Map<String, dynamic> toJson() => _$LocationDataToJson(this);
}

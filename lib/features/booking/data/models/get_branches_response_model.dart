import 'package:json_annotation/json_annotation.dart';

part 'get_branches_response_model.g.dart';

@JsonSerializable()
class GetBranchesResponseModel {
  final bool? success;
  final String? message;
  final List<BranchData>? data;

  GetBranchesResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory GetBranchesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetBranchesResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetBranchesResponseModelToJson(this);
}

@JsonSerializable()
class BranchData {
  final int? id;
  @JsonKey(name: 'name_ar')
  final String? nameAr;
  @JsonKey(name: 'name_en')
  final String? nameEn;
  @JsonKey(name: 'city_id')
  final int? cityId;
  @JsonKey(name: 'district_id')
  final int? districtId;
  final BranchLocation? location;
  @JsonKey(name: 'max_orders')
  final int? maxOrders;
  final BranchCity? city;
  final BranchDistrict? district;

  BranchData({
    this.id,
    this.nameAr,
    this.nameEn,
    this.cityId,
    this.districtId,
    this.location,
    this.maxOrders,
    this.city,
    this.district,
  });

  factory BranchData.fromJson(Map<String, dynamic> json) =>
      _$BranchDataFromJson(json);

  Map<String, dynamic> toJson() => _$BranchDataToJson(this);
}

@JsonSerializable()
class BranchLocation {
  final double? lat;
  final double? lng;

  BranchLocation({
    this.lat,
    this.lng,
  });

  factory BranchLocation.fromJson(Map<String, dynamic> json) =>
      _$BranchLocationFromJson(json);

  Map<String, dynamic> toJson() => _$BranchLocationToJson(this);
}

@JsonSerializable()
class BranchCity {
  final int? id;
  @JsonKey(name: 'name_ar')
  final String? nameAr;
  @JsonKey(name: 'name_en')
  final String? nameEn;

  BranchCity({
    this.id,
    this.nameAr,
    this.nameEn,
  });

  factory BranchCity.fromJson(Map<String, dynamic> json) =>
      _$BranchCityFromJson(json);

  Map<String, dynamic> toJson() => _$BranchCityToJson(this);
}

@JsonSerializable()
class BranchDistrict {
  final int? id;
  @JsonKey(name: 'name_ar')
  final String? nameAr;
  @JsonKey(name: 'name_en')
  final String? nameEn;

  BranchDistrict({
    this.id,
    this.nameAr,
    this.nameEn,
  });

  factory BranchDistrict.fromJson(Map<String, dynamic> json) =>
      _$BranchDistrictFromJson(json);

  Map<String, dynamic> toJson() => _$BranchDistrictToJson(this);
}

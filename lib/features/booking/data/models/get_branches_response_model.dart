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

class BranchLocation {
  final double? lat;
  final double? lng;

  BranchLocation({
    this.lat,
    this.lng,
  });

  factory BranchLocation.fromJson(Map<String, dynamic> json) {
    double? parsedLat;
    final rawLat = json['lat'];
    if (rawLat != null) {
      if (rawLat is num) {
        parsedLat = rawLat.toDouble();
      } else if (rawLat is String) {
        parsedLat = double.tryParse(rawLat);
      }
    }

    double? parsedLng;
    final rawLng = json['lng'] ?? json['long'];
    if (rawLng != null) {
      if (rawLng is num) {
        parsedLng = rawLng.toDouble();
      } else if (rawLng is String) {
        parsedLng = double.tryParse(rawLng);
      }
    }

    return BranchLocation(
      lat: parsedLat,
      lng: parsedLng,
    );
  }

  Map<String, dynamic> toJson() => {
        'lat': lat,
        'lng': lng,
      };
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

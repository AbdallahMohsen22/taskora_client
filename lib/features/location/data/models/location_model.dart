import 'package:freezed_annotation/freezed_annotation.dart';

part 'location_model.freezed.dart';
part 'location_model.g.dart';

@freezed
abstract class LocationModel with _$LocationModel {
  const factory LocationModel({
    required double lat,
    required double lng,
    required String address,
  }) = _LocationModel;

  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json); // ط®ظ„ظٹظ‡ ظٹظˆظ„ظ‘ط¯ ط£ظˆطھظˆظ…ط§طھظٹظƒ
}

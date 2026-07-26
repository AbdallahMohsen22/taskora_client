import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:taskora/features/ads/data/models/one_advertisement_details_response_model.dart';

part 'ad_details_state.freezed.dart';

@freezed
sealed class AdDetailsState with _$AdDetailsState {
  const factory AdDetailsState.initial() = _Initial;
  const factory AdDetailsState.loading() = _Loading;
  const factory AdDetailsState.success({
    required AdvertisementDetails advertisementDetails,
  }) = _Success;
  const factory AdDetailsState.error({
    required String message,
  }) = _Error;
}

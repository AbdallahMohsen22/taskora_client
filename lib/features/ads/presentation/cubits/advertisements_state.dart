import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:taskora/features/ads/data/models/get_all_advertisement_response_model.dart';

part 'advertisements_state.freezed.dart';

@freezed
sealed class AdvertisementsState with _$AdvertisementsState {
  const factory AdvertisementsState.initial() = _Initial;
  const factory AdvertisementsState.loading() = _Loading;
  const factory AdvertisementsState.success({
    required AdvertisementData advertisementsData,
    @Default(false) bool isLoadingMore,
  }) = _Success;
  const factory AdvertisementsState.empty() = _Empty;
  const factory AdvertisementsState.error({
    required String message,
  }) = _Error;
}

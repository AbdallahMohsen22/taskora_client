import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_advertisement_state.freezed.dart';

@freezed
sealed class CreateAdvertisementState with _$CreateAdvertisementState {
  const factory CreateAdvertisementState.initial() = _Initial;
  const factory CreateAdvertisementState.loading() = _Loading;
  const factory CreateAdvertisementState.success({
    @Default('Advertisement created successfully') String message,
  }) = _Success;
  const factory CreateAdvertisementState.error({
    required String message,
  }) = _Error;
}

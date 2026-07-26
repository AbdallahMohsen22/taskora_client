part of 'offers_cubit.dart';

@freezed
sealed class OffersState with _$OffersState {
  const factory OffersState.initial() = _Initial;
  const factory OffersState.loading() = _Loading;
  const factory OffersState.success({
    required List<OfferItem> offers,
  }) = _Success;
  const factory OffersState.empty() = _Empty;
  const factory OffersState.error({
    required String message,
  }) = _Error;
}

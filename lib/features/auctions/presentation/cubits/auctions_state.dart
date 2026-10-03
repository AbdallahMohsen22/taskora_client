import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:taskora/features/auctions/data/models/get_all_auctions_response_model.dart';

part 'auctions_state.freezed.dart';

@freezed
sealed class AuctionsState with _$AuctionsState {
  const factory AuctionsState.initial() = _Initial;
  const factory AuctionsState.loading() = _Loading;
  const factory AuctionsState.success({
    required AuctionData auctionsData,
    @Default(false) bool isLoadingMore,
  }) = _Success;
  const factory AuctionsState.empty() = _Empty;
  const factory AuctionsState.error({
    required String message,
  }) = _Error;
}

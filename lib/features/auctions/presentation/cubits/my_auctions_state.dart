import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:taskora/features/auctions/data/models/get_all_auctions_response_model.dart';

part 'my_auctions_state.freezed.dart';

@freezed
sealed class MyAuctionsState with _$MyAuctionsState {
  const factory MyAuctionsState.initial() = _Initial;
  const factory MyAuctionsState.loading() = _Loading;
  const factory MyAuctionsState.success({
    required AuctionData auctionsData,
  }) = _Success;
  const factory MyAuctionsState.empty() = _Empty;
  const factory MyAuctionsState.error({
    required String message,
  }) = _Error;
}

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:taskora/features/auctions/data/models/get_all_auctions_response_model.dart';

part 'auction_bids_state.freezed.dart';

@freezed
sealed class AuctionBidsState with _$AuctionBidsState {
  const factory AuctionBidsState.initial() = _Initial;
  const factory AuctionBidsState.loading() = _Loading;
  const factory AuctionBidsState.success({
    required List<AuctionBid> bids,
    @Default(false) bool isPlacingBid,
  }) = _Success;
  const factory AuctionBidsState.error({
    required String message,
  }) = _Error;
}

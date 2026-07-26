import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:taskora/features/auctions/data/models/one_auction_details_response_model.dart';

part 'auction_details_state.freezed.dart';

@freezed
sealed class AuctionDetailsState with _$AuctionDetailsState {
  const factory AuctionDetailsState.initial() = _Initial;
  const factory AuctionDetailsState.loading() = _Loading;
  const factory AuctionDetailsState.success({
    required AuctionDetailsData auctionDetails,
  }) = _Success;
  const factory AuctionDetailsState.error({
    required String message,
  }) = _Error;
}

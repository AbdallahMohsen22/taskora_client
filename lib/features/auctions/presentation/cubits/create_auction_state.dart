import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_auction_state.freezed.dart';

@freezed
sealed class CreateAuctionState with _$CreateAuctionState {
  const factory CreateAuctionState.initial() = _Initial;
  const factory CreateAuctionState.loading() = _Loading;
  const factory CreateAuctionState.success({
    @Default('Auction created successfully') String message,
  }) = _Success;
  const factory CreateAuctionState.error({
    required String message,
  }) = _Error;
}

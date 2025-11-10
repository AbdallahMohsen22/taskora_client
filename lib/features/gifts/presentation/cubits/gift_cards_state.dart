import 'package:taskora/features/gifts/data/models/get_all_gift_cards_response_model.dart';

sealed class GiftCardsState {
  const GiftCardsState();
}

class GiftCardsInitial extends GiftCardsState {
  const GiftCardsInitial();
}

class GiftCardsLoading extends GiftCardsState {
  const GiftCardsLoading();
}

class GiftCardsSuccess extends GiftCardsState {

  const GiftCardsSuccess({required this.giftCards});
  final List<GiftCardData> giftCards;
}

class GiftCardsEmpty extends GiftCardsState {
  const GiftCardsEmpty();
}

class GiftCardsError extends GiftCardsState {

  const GiftCardsError({required this.message});
  final String message;
}

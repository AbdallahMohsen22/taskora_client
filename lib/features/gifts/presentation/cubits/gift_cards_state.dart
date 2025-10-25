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
  final List<GiftCardData> giftCards;

  const GiftCardsSuccess({required this.giftCards});
}

class GiftCardsEmpty extends GiftCardsState {
  const GiftCardsEmpty();
}

class GiftCardsError extends GiftCardsState {
  final String message;

  const GiftCardsError({required this.message});
}

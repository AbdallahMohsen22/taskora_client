import 'package:taskora/features/gifts/data/models/send_gifts_response_model.dart';

sealed class SendGiftState {
  const SendGiftState();
}

class SendGiftInitial extends SendGiftState {
  const SendGiftInitial();
}

class SendGiftLoading extends SendGiftState {
  const SendGiftLoading();
}

class SendGiftSuccess extends SendGiftState {
  final SendGiftsResponseModel response;

  const SendGiftSuccess({required this.response});
}

class SendGiftError extends SendGiftState {
  final String message;

  const SendGiftError({required this.message});
}


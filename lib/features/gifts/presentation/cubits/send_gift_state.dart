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

  const SendGiftSuccess({required this.response});
  final SendGiftsResponseModel response;
}

class SendGiftError extends SendGiftState {

  const SendGiftError({required this.message});
  final String message;
}

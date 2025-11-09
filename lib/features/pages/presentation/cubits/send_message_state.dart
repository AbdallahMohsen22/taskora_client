import 'package:taskora/features/pages/data/models/send_message_response_model.dart';

sealed class SendMessageState {
  const SendMessageState();
}

class SendMessageInitial extends SendMessageState {
  const SendMessageInitial();
}

class SendMessageLoading extends SendMessageState {
  const SendMessageLoading();
}

class SendMessageSuccess extends SendMessageState {
  final SendMessageResponseModel response;

  const SendMessageSuccess({required this.response});
}

class SendMessageError extends SendMessageState {
  final String message;

  const SendMessageError({required this.message});
}


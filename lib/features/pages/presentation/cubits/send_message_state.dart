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

  const SendMessageSuccess({required this.response});
  final SendMessageResponseModel response;
}

class SendMessageError extends SendMessageState {

  const SendMessageError({required this.message});
  final String message;
}

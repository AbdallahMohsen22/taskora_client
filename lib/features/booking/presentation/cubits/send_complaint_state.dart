import 'package:taskora/features/booking/data/models/send_complaint_response_model.dart';

abstract class SendComplaintState {
  const SendComplaintState();
}

class SendComplaintInitial extends SendComplaintState {
  const SendComplaintInitial();
}

class SendComplaintLoading extends SendComplaintState {
  const SendComplaintLoading();
}

class SendComplaintSuccess extends SendComplaintState {
  const SendComplaintSuccess(this.response);
  final SendComplaintResponseModel response;
}

class SendComplaintError extends SendComplaintState {
  const SendComplaintError(this.message);
  final String message;
}

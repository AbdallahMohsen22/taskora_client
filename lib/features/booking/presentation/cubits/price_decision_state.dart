import 'package:taskora/features/booking/data/models/accept_price_response_model.dart';

abstract class PriceDecisionState {
  const PriceDecisionState();
}

class PriceDecisionInitial extends PriceDecisionState {
  const PriceDecisionInitial();
}

class PriceDecisionLoading extends PriceDecisionState {
  const PriceDecisionLoading();
}

class PriceAcceptedSuccess extends PriceDecisionState {
  const PriceAcceptedSuccess(this.message, this.data);
  final String message;
  final AcceptPriceData? data;
}

class PriceRejectedSuccess extends PriceDecisionState {
  const PriceRejectedSuccess(this.message);
  final String message;
}

class PriceDecisionError extends PriceDecisionState {
  const PriceDecisionError(this.message);
  final String message;
}

import 'package:taskora/features/wallet/data/models/get_balance_response_model.dart';

sealed class BalanceState {
  const BalanceState();
}

class BalanceInitial extends BalanceState {
  const BalanceInitial();
}

class BalanceLoading extends BalanceState {
  const BalanceLoading();
}

class BalanceSuccess extends BalanceState {

  const BalanceSuccess({required this.balanceData});
  final BalanceData balanceData;
}

class BalanceError extends BalanceState {

  const BalanceError({required this.message});
  final String message;
}

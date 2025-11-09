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
  final BalanceData balanceData;

  const BalanceSuccess({required this.balanceData});
}

class BalanceError extends BalanceState {
  final String message;

  const BalanceError({required this.message});
}


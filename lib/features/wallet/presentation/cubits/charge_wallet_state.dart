import 'package:taskora/features/wallet/data/models/charge_wallet_response_model.dart';

sealed class ChargeWalletState {
  const ChargeWalletState();
}

class ChargeWalletInitial extends ChargeWalletState {
  const ChargeWalletInitial();
}

class ChargeWalletLoading extends ChargeWalletState {
  const ChargeWalletLoading();
}

class ChargeWalletSuccess extends ChargeWalletState {
  const ChargeWalletSuccess({required this.response});

  final ChargeWalletResponseModel response;
}

class ChargeWalletError extends ChargeWalletState {
  const ChargeWalletError({required this.message});

  final String message;
}




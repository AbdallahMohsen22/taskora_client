import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/wallet/data/models/charge_wallet_request_body.dart';
import 'package:taskora/features/wallet/data/repositories/wallet_repository.dart';
import 'package:taskora/features/wallet/presentation/cubits/charge_wallet_state.dart';

class ChargeWalletCubit extends Cubit<ChargeWalletState> {
  ChargeWalletCubit() : super(const ChargeWalletInitial());

  final WalletRepository _walletRepository = di<WalletRepository>();

  Future<void> chargeWallet({required int amount}) async {
    if (amount <= 0) {
      emit(const ChargeWalletError(message: 'Amount must be greater than zero'));
      return;
    }

    emit(const ChargeWalletLoading());

    try {
      final response = await _walletRepository.chargeWallet(
        ChargeWalletRequestBody(amount: amount),
      );

      if ((response.success ?? false) &&
          (response.data?.paymentUrl?.isNotEmpty ?? false)) {
        emit(ChargeWalletSuccess(response: response));
        logI('Charge wallet request successful');
      } else {
        emit(
          ChargeWalletError(
            message: response.message ?? 'Failed to initiate payment',
          ),
        );
        logE('Charge wallet failed: ${response.message}');
      }
    } catch (error) {
      emit(ChargeWalletError(message: error.toString()));
      logE('Charge wallet error: $error');
    }
  }

  void reset() {
    emit(const ChargeWalletInitial());
  }
}


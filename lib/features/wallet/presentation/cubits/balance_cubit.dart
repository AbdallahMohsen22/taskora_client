import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/wallet/data/repositories/wallet_repository.dart';
import 'package:taskora/features/wallet/presentation/cubits/balance_state.dart';

class BalanceCubit extends Cubit<BalanceState> {
  BalanceCubit() : super(const BalanceInitial());

  static BalanceCubit get(BuildContext context) =>
      BlocProvider.of<BalanceCubit>(context);

  final WalletRepository _walletRepository = di<WalletRepository>();

  Future<void> getMyBalance({bool forceRefresh = false}) async {
    // Avoid loading if already loading
    if (state is BalanceLoading) return;

    // Avoid loading if already loaded and not forcing refresh
    if (!forceRefresh && state is BalanceSuccess) return;

    // If not forcing refresh and repository has a valid cache, emit success immediately
    if (!forceRefresh && _walletRepository.hasValidCache) {
      final cached = _walletRepository.cachedBalance;
      if (cached != null && cached.data != null) {
        emit(BalanceSuccess(balanceData: cached.data!));
        return;
      }
    }

    emit(const BalanceLoading());

    try {
      final response = await _walletRepository.getMyBalance(forceRefresh: forceRefresh);

      if (response.success) {
        if (response.data != null) {
          emit(BalanceSuccess(balanceData: response.data!));
          logI('Balance loaded successfully: ${response.data!.balance}');
        } else {
          emit(const BalanceError(message: 'Balance data is empty'));
        }
      } else {
        emit(BalanceError(message: response.message));
        logE('Failed to load balance: ${response.message}');
      }
    } catch (e) {
      emit(BalanceError(message: e.toString()));
      logE('Error loading balance: $e');
    }
  }

  void refreshBalance() {
    getMyBalance(forceRefresh: true);
  }
}

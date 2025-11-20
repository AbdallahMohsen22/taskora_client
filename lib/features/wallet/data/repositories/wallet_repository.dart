import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/wallet/data/models/charge_wallet_request_body.dart';
import 'package:taskora/features/wallet/data/models/charge_wallet_response_model.dart';
import 'package:taskora/features/wallet/data/models/get_balance_response_model.dart';

class WalletRepository {
  final ApiClient _apiClient = di<ApiClient>();

  Future<GetBalanceResponseModel> getMyBalance() async {
    try {
      return await _apiClient.getMyBalance();
    } catch (e) {
      rethrow;
    }
  }

  Future<ChargeWalletResponseModel> chargeWallet(
    ChargeWalletRequestBody body,
  ) async {
    try {
      return await _apiClient.chargeWallet(body);
    } catch (e) {
      rethrow;
    }
  }
}

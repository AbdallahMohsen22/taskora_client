import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/service/api_client.dart';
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
}


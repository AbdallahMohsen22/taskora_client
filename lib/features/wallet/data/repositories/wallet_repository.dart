import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/wallet/data/models/charge_wallet_request_body.dart';
import 'package:taskora/features/wallet/data/models/charge_wallet_response_model.dart';
import 'package:taskora/features/wallet/data/models/get_balance_response_model.dart';

class WalletRepository {
  final ApiClient _apiClient = di<ApiClient>();

  GetBalanceResponseModel? _cachedBalance;
  DateTime? _lastFetchTime;

  GetBalanceResponseModel? get cachedBalance => _cachedBalance;

  bool get hasValidCache {
    if (_cachedBalance == null || _lastFetchTime == null) return false;
    // Cache is valid for 30 seconds
    return DateTime.now().difference(_lastFetchTime!) < const Duration(seconds: 30);
  }

  Future<GetBalanceResponseModel> getMyBalance({bool forceRefresh = false}) async {
    final now = DateTime.now();
    if (!forceRefresh && hasValidCache) {
      return _cachedBalance!;
    }

    try {
      final response = await _apiClient.getMyBalance();
      if (response.success) {
        _cachedBalance = response;
        _lastFetchTime = now;
      }
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<ChargeWalletResponseModel> chargeWallet(
    ChargeWalletRequestBody body,
  ) async {
    try {
      final response = await _apiClient.chargeWallet(body);
      // Invalidate balance cache upon successful wallet charge
      if (response.success ?? false) {
        _cachedBalance = null;
        _lastFetchTime = null;
      }
      return response;
    } catch (e) {
      rethrow;
    }
  }
}

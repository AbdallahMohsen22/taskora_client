import 'package:injectable/injectable.dart';
import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/notifications/data/models/update_fcm_token_request_model.dart';
import 'package:taskora/features/notifications/data/models/update_fcm_token_response_model.dart';

@injectable
class FcmTokenRepository {
  const FcmTokenRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<UpdateFcmTokenResponseModel> updateFcmToken({required String token}) {
    // Adjust if endpoint needs userId in path or body; assuming headers/context carry auth
    final body = UpdateFcmTokenRequestModel(fcmDeviceToken: token);
    return _apiClient.updateFcmToken(body);
  }
}

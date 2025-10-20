import 'package:injectable/injectable.dart';
import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/auth/verify_account/data/models/resend_otp_request_model.dart';
import 'package:taskora/features/auth/verify_account/data/models/resend_otp_response_model.dart';

@injectable
class ResendOtpRepository {
  const ResendOtpRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<ResendOtpResponseModel> resendOtp(ResendOtpRequestModel requestModel) {
    return _apiClient.resendOtp(requestModel);
  }
}

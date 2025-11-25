import 'package:injectable/injectable.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/gifts/data/models/send_gifts_request_model.dart';
import 'package:taskora/features/gifts/data/models/send_gifts_response_model.dart';
import 'package:taskora/features/gifts/data/repositories/send_gift_repository.dart';

@injectable
class SendGiftService {
  final SendGiftRepository _sendGiftRepository = di<SendGiftRepository>();

  /// Sends a gift to another user
  /// Returns null if failed, otherwise returns the response data
  Future<SendGiftsResponseModel?> sendGift(
    SendGiftsRequestModel request,
  ) async {
    try {
      final response = await _sendGiftRepository.sendGift(request);

      if (response.success == true) {
        logI('Successfully sent gift to user');
        return response;
      } else {
        logW('Failed to send gift: ${response.message}');
        return response;
      }
    } catch (e) {
      logE('Error sending gift: $e');
      return null;
    }
  }
}





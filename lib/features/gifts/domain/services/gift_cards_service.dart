import 'package:injectable/injectable.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/gifts/data/models/get_all_gift_cards_response_model.dart';
import 'package:taskora/features/gifts/data/repositories/gift_cards_repository.dart';

@injectable
class GiftCardsService {
  final GiftCardsRepository _giftCardsRepository = di<GiftCardsRepository>();

  /// Gets all gift cards from the API
  /// Returns null if failed, otherwise returns the gift cards data
  Future<GetAllGiftCardsResponseModel?> getAllGiftCards() async {
    try {
      final response = await _giftCardsRepository.getGiftCards();

      if (response.success ?? false && response.data != null) {
        logI(
          'Successfully fetched ${response.data!.length} gift cards',
        );
        return response;
      } else {
        logW('Failed to get gift cards: ${response.message}');
        return null;
      }
    } catch (e) {
      logE('Error fetching gift cards: $e');
      return null;
    }
  }

  /// Gets gift cards list from the API
  /// Returns empty list if failed, otherwise returns the gift cards list
  Future<List<GiftCardData>> getGiftCardsList() async {
    try {
      final giftCardsData = await getAllGiftCards();
      return giftCardsData?.data ?? [];
    } catch (e) {
      logE('Error getting gift cards list: $e');
      return [];
    }
  }
}

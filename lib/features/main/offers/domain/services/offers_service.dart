import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/main/offers/data/models/get_all_offers_response_model.dart';
import 'package:taskora/features/main/offers/data/repositories/offers_repository.dart';

class OffersService {
  final OffersRepository _packagesRepository = di<OffersRepository>();

  /// Gets all Offers from the API
  /// Returns null if failed, otherwise returns the Offers data
  Future<OffersData?> getAllOffers() async {
    try {
      final response = await _packagesRepository.getAllOffers();

      if (response.success ?? false) {
        logI(
          'Successfully fetched ${response.data!.data?.length ?? 0} Offers',
        );
        return response.data;
      } else {
        logW('Failed to get Offers: ${response.message}');
        return null;
      }
    } catch (e) {
      logE('Error fetching Offers: $e');
      return null;
    }
  }
}

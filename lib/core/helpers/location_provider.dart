import 'package:taskora/core/constants/cache_constants.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/helpers/cache_helper.dart';
import 'package:taskora/core/service/location_service.dart';
import 'package:taskora/generated/l10n.dart';

class LocationProvider {
  static Future<String> getLocation() async {
    final cached = await CacheHelper.getData(CacheConstants.userLocation);

    if (cached != null && cached is String && cached.isNotEmpty) {
      return cached;
    }

    final locationService = di<LocationService>();
    try {
      final location = await locationService.getReadableLocation();

      await CacheHelper.setData(CacheConstants.userLocation, location);
      return location;
    } catch (e) {
      try {
        return S.current.unknown;
      } catch (_) {
        return "Unknown location";
      }
    }
  }
}

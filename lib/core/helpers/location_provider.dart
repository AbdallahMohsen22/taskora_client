import 'package:taskora/core/constants/cache_constants.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/helpers/cache_helper.dart';
import 'package:taskora/core/service/location_service.dart';
import 'package:taskora/generated/l10n.dart';

class LocationProvider {
  // Reuses a very recent reading instead of hitting GPS/geocoding again
  // when several widgets ask for the location within a short window
  // (e.g. switching tabs back and forth).
  static const _freshWindow = Duration(seconds: 20);

  // Neither the GPS fix nor the reverse-geocoding call has a built-in
  // timeout, so a weak signal or flaky network can hang the request
  // forever. Bound it so the UI always settles on a value.
  static const _liveFetchTimeout = Duration(seconds: 8);

  static String? _lastLocation;
  static DateTime? _lastFetchedAt;
  static Future<String>? _inFlightRequest;

  static Future<String> getLocation() {
    final lastFetchedAt = _lastFetchedAt;
    if (_lastLocation != null &&
        lastFetchedAt != null &&
        DateTime.now().difference(lastFetchedAt) < _freshWindow) {
      return Future.value(_lastLocation);
    }

    return _inFlightRequest ??= _fetchCurrentLocation().whenComplete(() {
      _inFlightRequest = null;
    });
  }

  static Future<String> _fetchCurrentLocation() async {
    final locationService = di<LocationService>();
    try {
      final location = await locationService.getReadableLocation().timeout(
        _liveFetchTimeout,
      );
      _lastLocation = location;
      _lastFetchedAt = DateTime.now();
      await CacheHelper.setData(CacheConstants.userLocation, location);
      return location;
    } catch (e) {
      // Live fetch failed or timed out (permission denied, GPS off, no
      // signal, ...): fall back to the last known location instead of
      // leaving the UI stuck on a loading state.
      final cached = await CacheHelper.getData(CacheConstants.userLocation);
      if (cached is String && cached.isNotEmpty) {
        return cached;
      }
      try {
        return S.current.unknown;
      } catch (_) {
        return "Unknown location";
      }
    }
  }
}

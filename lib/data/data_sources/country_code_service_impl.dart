import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart';

import 'i_location_services/i_country_code_service.dart';

class CountryCodeServiceImpl extends ICountryCodeService {
  Geocoding? _geocoding;

  Geocoding? _getGeocoding() {
    if (GeocodingPlatformFactory.instance == null) {
      return null;
    }
    return _geocoding ??= Geocoding();
  }

  @override
  Future<String?> getCountryCode({
    required double lat,
    required double lon,
  }) async {
    try {
      final Geocoding? geocoding = _getGeocoding();
      if (geocoding == null) {
        debugPrint(
          'CountryCodeServiceImpl | getCountryCode | Geocoding is not supported on this platform',
        );
        return null;
      }

      return (await geocoding.placemarkFromCoordinates(lat, lon))
          .first
          .isoCountryCode;
    } catch (e) {
      debugPrint('CountryCodeServiceImpl | getCountryCode | error: $e');
      return null;
    }
  }
}

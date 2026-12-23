import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart';

import 'i_location_services/i_city_name_service.dart';

class CityNameServiceImpl extends ICityNameService {
  Geocoding? _geocoding;

  Geocoding? _getGeocoding() {
    if (GeocodingPlatformFactory.instance == null) {
      return null;
    }
    return _geocoding ??= Geocoding();
  }

  @override
  Future<String?> getCityName({
    required double lat,
    required double lon,
  }) async {
    try {
      final Geocoding? geocoding = _getGeocoding();
      if (geocoding == null) {
        debugPrint(
          'CityNameServiceImpl | getCityName | Geocoding is not supported on this platform',
        );
        return null;
      }

      final Placemark placeMark = (await geocoding.placemarkFromCoordinates(
        lat,
        lon,
      ))
          .first;

      final String name = placeMark.name ?? '';
      final String subLocality = placeMark.subLocality?.trim() ?? '';
      final String locality = placeMark.locality?.trim() ?? '';
      final String administrativeArea = placeMark.administrativeArea ?? '';
      final String postalCode = placeMark.postalCode ?? '';
      final String isoCountryCode = placeMark.isoCountryCode ?? '';
      final String country = placeMark.country ?? '';

      final String address =
          "$name, $subLocality, $locality, $administrativeArea "
          "postalCode: $postalCode, isoCountryCode: $isoCountryCode $country";
      debugPrint('CityNameServiceImpl | getCityName | address : $address');

      final List<String> locationParts = [
        subLocality,
        locality,
        administrativeArea,
        country,
      ];

      final String cityName = locationParts.firstWhere(
        (part) => part.isNotEmpty,
        orElse: () => address,
      );

      debugPrint('CityNameServiceImpl | getCityName | cityName: $cityName');
      return cityName;
    } catch (e) {
      debugPrint('CityNameServiceImpl | getCityName | error: $e');
      return null;
    }
  }
}

import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart';

import 'i_location_services/i_address_service.dart';

class AddressServiceImpl extends IAddressService {
  Geocoding? _geocoding;

  Geocoding? _getGeocoding() {
    if (GeocodingPlatformFactory.instance == null) {
      return null;
    }
    return _geocoding ??= Geocoding();
  }

  @override
  Future<Placemark?> getAddress({
    required double lat,
    required double lon,
  }) async {
    try {
      final Geocoding? geocoding = _getGeocoding();
      if (geocoding == null) {
        debugPrint(
          'AddressServiceImpl | getAddress | Geocoding is not supported on this platform',
        );
        return null;
      }

      // Call placemarkFromCoordinates on the geocoding instance
      final Placemark placeMark = (await geocoding.placemarkFromCoordinates(
        lat,
        lon,
      ))
          .first;

      debugPrint(
        'AddressServiceImpl | getAddress | address : ${placeMark.toString()}',
      );
      return placeMark;
    } catch (e) {
      debugPrint('AddressServiceImpl | getAddress | error: $e');
    }
    return null;
  }
}

// class AddressServiceImpl extends IAddressService {
//   @override
//   Future<Placemark?> getAddress({
//     required double lat,
//     required double lon,
//   }) async {
//     try {
//       final Placemark placeMark = (await placemarkFromCoordinates(
//         lat,
//         lon,
//       )).first;
//       debugPrint(
//         'AddressServiceImpl | getAddress | address : ${placeMark.toString()}',
//       );
//       return placeMark;
//     } catch (e) {
//       debugPrint('AddressServiceImpl | getAddress | error: $e');
//     }
//     return null;
//   }
// }

import 'package:flutter_test/flutter_test.dart';
import 'package:location_reader/data/data_sources/address_service_impl.dart';
import 'package:location_reader/data/data_sources/city_name_service_impl.dart';
import 'package:location_reader/data/data_sources/country_code_service_impl.dart';

void main() {
  group('Geocoding services without platform factory', () {
    test('CityNameServiceImpl constructs and returns null safely', () async {
      final service = CityNameServiceImpl();
      final result = await service.getCityName(lat: 23.8103, lon: 90.4125);
      expect(result, isNull);
    });

    test('AddressServiceImpl constructs and returns null safely', () async {
      final service = AddressServiceImpl();
      final result = await service.getAddress(lat: 23.8103, lon: 90.4125);
      expect(result, isNull);
    });

    test('CountryCodeServiceImpl constructs and returns null safely', () async {
      final service = CountryCodeServiceImpl();
      final result = await service.getCountryCode(lat: 23.8103, lon: 90.4125);
      expect(result, isNull);
    });
  });
}

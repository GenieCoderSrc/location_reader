# Changelog

All notable changes to this project will be documented in this file.

## 0.0.14

### Jan 1, 2027

### ✨ Updated

- Updated `firestore_db_impl` to `^0.0.11`.

## 0.0.13

### Dec 27, 2026

### ✨ Updated

- Updated `exception_type` to `^0.1.1`.
- Updated `i_tdd` to `^0.0.8`.

## 0.0.12

### Dec 26, 2026

### ✨ Updated

- Updated `firestore_db_impl` to `^0.0.10`.
- Updated `i_tdd` to `^0.0.7`.

## 0.0.11

### Dec 26, 2026

### ✨ Updated

- Updated `exception_type` to `^0.1.0`.
- Updated `i_tdd` to `^0.0.6`.

## 0.0.10

### Dec 24, 2026

### 🐛 Fixed

- Lazily initialized `Geocoding` in `CityNameServiceImpl`, `AddressServiceImpl`, and `CountryCodeServiceImpl` and guarded against missing `GeocodingPlatformFactory.instance` so they do not crash on web/desktop or unsupported platforms during DI creation.

## 0.0.9

### Sep 30, 2026

### 🐛 Fixed

- Fixed `CityNameServiceImpl` and `CountryCodeServiceImpl` to use `Geocoding` instance for `placemarkFromCoordinates` calls.

### ✨ Updated

- Updated `firestore_db_impl` to 0.0.8
- Updated `geo_lat_lon` to 0.0.7
- Updated `equatable` to 3.0.0
- Updated `cloud_firestore` to 6.10.1

## 0.0.8

### Jun 15, 2026

### ✨ Updated

- Synchronized recursive dependencies and bumped version for stability.

## 0.0.7

### Aug 26, 2025

### ✨ Added

- Added `clear` method on LocationPickerCubit
- Updated `cloud_firestore` to 6.0.1

## 0.0.6

### Aug 22, 2025

### ✨ Updated

- Updated `exception_type` to 0.0.4
- Updated `i_tdd` to 0.0.3
- Updated `get_it_di_global_variable` to 0.0.6
- Updated `navigation_without_context` to 0.0.4
- Updated `firestore_db_impl` to 0.0.4
- Updated `geo_lat_lon` to 0.0.4
- Removed `flutter_lints` Dependency
- Updated Dart sdk to 3.9.0

## 0.0.5

### Aug 6, 2025

- Updated `geo_lat_lon` dependency to `^0.0.3`.
- Removed `LoadingCubit` dependency.

## 0.0.4

- Change Register Location Bloc Provider File.

## 0.0.3

- Added Register Location Bloc Provider.

## 0.0.2

### Added

- update export File.
- create location Firestore Crud Service Impl File.
- create I Location Permission Manager File.

## 0.0.1

### Added

- Initial release of `location_reader`.
- Support for retrieving current location using `Geolocator`.
- Reverse geocoding (latitude/longitude to city/country) using `geocoding`.
- `GeoFirePoint` generation for Firebase using `geoflutterfire2`.
- Nearby location queries with Firestore.
- Permission handling for location access.
- Clean architecture setup with services, repositories, and use cases.
- UI widgets: `LocationPicker`, `CountryCodeLoader`.
- Error handling with `dartz` and custom error classes.
- JSON serialization with `json_serializable`.

---

This project adheres to [Semantic Versioning](https://semver.org/).

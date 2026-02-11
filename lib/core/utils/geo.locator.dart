// import 'package:geolocator/geolocator.dart';
// import 'package:geocoding/geocoding.dart';

// class LocationUtil {
//   static Future<bool> checkAndRequestLocationPermission() async {
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       return false;
//     }

//     LocationPermission permission = await Geolocator.checkPermission();

//     // Permission denied
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();

//       if (permission == LocationPermission.denied) {
//         return false;
//       }
//     }

//     // Permission permanently denied
//     if (permission == LocationPermission.deniedForever) {
//       return false;
//     }

//     return true;
//   }

//   /// Step 2: Get current position (Lat/Lng)
//   static Future<Position?> getCurrentLocation() async {
//     final hasPermission = await checkAndRequestLocationPermission();

//     if (!hasPermission) return null;

//     return await Geolocator.getCurrentPosition(
//       desiredAccuracy: LocationAccuracy.high,
//     );
//   }

//   /// Step 3: Get address from Lat/Lng
//   static Future<String?> getAddressFromLatLng({
//     required double latitude,
//     required double longitude,
//   }) async {
//     try {
//       List<Placemark> placemarks = await placemarkFromCoordinates(
//         latitude,
//         longitude,
//       );

//       if (placemarks.isEmpty) return null;

//       final place = placemarks.first;

//       return [
//         // place.name,
//         place.subLocality,
//         place.locality,
//         place.administrativeArea,
//         //  place.postalCode,
//         // place.country,
//       ].where((e) => e != null && e.isNotEmpty).join(', ');
//     } catch (e) {
//       return null;
//     }
//   }

//   static Future<LocationResult?> getLocationWithAddress() async {
//     final position = await getCurrentLocation();
//     if (position == null) return null;

//     final address = await getAddressFromLatLng(
//       latitude: position.latitude,
//       longitude: position.longitude,
//     );

//     return LocationResult(
//       latitude: position.latitude,
//       longitude: position.longitude,
//       address: address,
//     );
//   }
// }

// class LocationResult {
//   final double latitude;
//   final double longitude;
//   final String? address;

//   LocationResult({
//     required this.latitude,
//     required this.longitude,
//     this.address,
//   });
// }

import 'dart:async';
import 'package:location/location.dart' as location_package;
import 'package:geocoding/geocoding.dart';
import '../Models/LocationDataModel.dart';

class LocationService {
  final location_package.Location _location = location_package.Location();

  Future<LocationData> getCurrentLocation() async {
    DateTime dateTime = DateTime.now();
    LocationData locationData;

    try {
      location_package.LocationData currentLocation = await _location.getLocation();
      String? locationName = await _getLocationName(currentLocation.latitude!, currentLocation.longitude!);
      locationData = LocationData(dateTime: dateTime, locationName: locationName ?? "Unknown");
    } catch (e) {
      // Handle location access denied or other errors
      locationData = LocationData(dateTime: dateTime, locationName: "Unknown");
    }

    return locationData;
  }

  Future<String?> _getLocationName(double latitude, double longitude) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(latitude, longitude);
      if (placemarks.isNotEmpty) {
        String country = placemarks[0].country ?? "";
        String administrativeArea = placemarks[0].administrativeArea ?? "";
        return (country.isNotEmpty && administrativeArea.isNotEmpty) ? "$country, $administrativeArea" : null;
      } else {
        return null;
      }
    } catch (e) {
      print("Error fetching location name: $e");
      return null;
    }
  }
}

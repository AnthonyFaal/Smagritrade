import 'dart:convert';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/LocationData.dart';

class WeatherService {
  Future<WeatherData> getWeatherData(Position position) async {
    try {
      final String apiKey = dotenv.env['WEATHER_API_KEY']!;
      final String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';
      final String apiUrl =
          '$baseUrl?lat=${position.latitude}&lon=${position.longitude}&appid=$apiKey';

      print('Latitude: ${position.latitude}');
      print('Longitude: ${position.longitude}');
      print('API URL: $apiUrl');

      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return WeatherData.fromJson(jsonData);
      } else {
        throw Exception('Failed to load weather data: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching weather data: $e');
      rethrow;
    }
  }
}

class LocationService {
  Future<Position> getCurrentLocation() async {
    try {
      final position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      print('Latitude: ${position.latitude}');
      print('Longitude: ${position.longitude}');
      return position;
    } catch (e) {
      print("Error getting location: $e");
      rethrow;
    }
  }
}

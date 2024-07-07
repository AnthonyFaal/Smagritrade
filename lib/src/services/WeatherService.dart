import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/weather.dart';

class WeatherService {
  final String apiKey = dotenv.env['WEATHER_API_KEY']!;
  final String baseUrl = 'http://api.openweathermap.org/data/2.5/weather';

  Future<Weather> fetchWeatherByLocation(double latitude, double longitude) async {
    final response = await http.get(Uri.parse('$baseUrl?lat=$latitude&lon=$longitude&appid=$apiKey&units=metric'));

    if (response.statusCode == 200) {
      return Weather.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load weather data');
    }
  }
}

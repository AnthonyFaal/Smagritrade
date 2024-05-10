import 'package:geolocator/geolocator.dart';


class WeatherData {
  final String date;
  final String location;
  final double humidity;
  final double windSpeed;
  final double temperature;

  WeatherData({
    required this.date,
    required this.location,
    required this.humidity,
    required this.windSpeed,
    required this.temperature,
  });

  factory WeatherData.fromJson(Map<String, dynamic> json) {
    return WeatherData(
      date: json['date'],
      location: json['location'],
      humidity: json['humidity'].toDouble(),
      windSpeed: json['windSpeed'].toDouble(),
      temperature: json['temperature'].toDouble(),
    );
  }
}


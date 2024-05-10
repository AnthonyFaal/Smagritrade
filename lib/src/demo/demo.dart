import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../models/LocationData.dart';
import '../services/WeatherService.dart';

class WeatherPage extends StatefulWidget {
  @override
  _WeatherPageState createState() => _WeatherPageState();
}
class _WeatherPageState extends State<WeatherPage> {
  WeatherData? _weatherData; // Change the type to nullable

  @override
  void initState() {
    super.initState();
    _fetchWeatherData();
  }

  Future<void> _fetchWeatherData() async {
    try {
      final locationService = LocationService();
      final Position position = await locationService.getCurrentLocation();

      final weatherService = WeatherService();
      final WeatherData weatherData = await weatherService.getWeatherData(position);

      setState(() {
        _weatherData = weatherData;
      });
    } catch (e) {
      print('Error fetching weather data: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Weather Forecast'),
      ),
      body: _weatherData != null
          ? _buildWeatherDetails()
          : Center(child: CircularProgressIndicator()),
    );
  }

  Widget _buildWeatherDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            'Date: ${_weatherData!.date}',
            style: TextStyle(fontSize: 18),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            'Location: ${_weatherData!.location}',
            style: TextStyle(fontSize: 18),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            'Humidity: ${_weatherData!.humidity}%',
            style: TextStyle(fontSize: 18),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            'Wind Speed: ${_weatherData!.windSpeed} m/s',
            style: TextStyle(fontSize: 18),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            'Temperature: ${_weatherData!.temperature}°C',
            style: TextStyle(fontSize: 18),
          ),
        ),
      ],
    );
  }
}

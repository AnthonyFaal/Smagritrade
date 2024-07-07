class Weather {
  final String description;
  final double temperature;
  final double feelsLike;
  final int pressure;
  final int humidity;
  final double windSpeed;
  final String country;
  final String cityName;

  Weather({
    required this.description,
    required this.temperature,
    required this.feelsLike,
    required this.pressure,
    required this.humidity,
    required this.windSpeed,
    required this.country,
    required this.cityName,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      description: json['weather'][0]['description'],
      temperature: json['main']['temp'],
      feelsLike: json['main']['feels_like'],
      pressure: json['main']['pressure'],
      humidity: json['main']['humidity'],
      windSpeed: json['wind']['speed'],
      country: json['sys']['country'],
      cityName: json['name'],
    );
  }
}

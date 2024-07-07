class SensorData {
  final double humidity;
  final int soilMoisture;
  final double temperature;
  final int waterLevel;
  final String testId;
  late final double soilFertility;

  SensorData({
    required this.humidity,
    required this.soilMoisture,
    required this.temperature,
    required this.waterLevel,
    required this.testId,
  }) {
    soilFertility = _calculateSoilFertility();
  }

  factory SensorData.fromMap(Map<dynamic, dynamic> data) {
    return SensorData(
      humidity: data['Humidity'].toDouble(),
      soilMoisture: data['Soil_moisture'],
      temperature: data['Temperature'].toDouble(),
      waterLevel: data['Waterlevel'],
      testId: data['testId'],
    );
  }

  double _calculateSoilFertility() {
    return (soilMoisture / 100.0) * 0.5 + (waterLevel / 100.0) * 0.3 + (25.0 - (temperature - 20.0).abs()) / 25.0 * 0.2;
  }
}
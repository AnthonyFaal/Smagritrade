import 'package:firebase_database/firebase_database.dart';

class Farm {
  final String farmId;
  final String uid;
  final String farmImage;
  final String name;
  final String size;
  final String location;
  final DateTime date; // Ensure that date is of type DateTime

  Farm({
    required this.farmId,
    required this.uid,
    required this.farmImage,
    required this.name,
    required this.size,
    required this.location,
    required this.date,
    
  });

  factory Farm.fromSnapshot(DataSnapshot snapshot) {
    final data = snapshot.value as Map<dynamic, dynamic>? ?? {};
    return Farm(
      farmId: snapshot.key ?? '',
      uid: data['uid'] ?? '',
      farmImage: data['farmImage'] ?? '',
      name: data['name'] ?? '',
      size: data['size'] ?? '',
      location: data['location'] ?? '',
      date: DateTime.parse(data['date']), // Ensure that date is parsed as DateTime
    );
  }
}


class SensorData {
  final double humidity;
  final double soilMoisture;
  final double temperature;
  final double waterLevel;

  SensorData({
    required this.humidity,
    required this.soilMoisture,
    required this.temperature,
    required this.waterLevel,
  });

  factory SensorData.fromJson(Map<String, dynamic> json) {
    return SensorData(
      humidity: json['Humidity'] ?? 0,
      soilMoisture: json['Soil_moisture'] ?? 0,
      temperature: json['Temperature']?.toDouble() ?? 0.0,
      waterLevel: json['Waterlevel'] ?? 0,
    );
  }
}


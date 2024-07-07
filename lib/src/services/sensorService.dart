import 'package:firebase_database/firebase_database.dart';
import '../models/sensor.dart';

class SensorService {
  final DatabaseReference _databaseRef = FirebaseDatabase.instance.ref();
  late Stream<DatabaseEvent> _dataStream;

  Stream<SensorData> get getSensorData {
    _dataStream = _databaseRef.child('test').onValue;
    return _dataStream.map((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>;
      return SensorData.fromMap(data);
    });
  }}

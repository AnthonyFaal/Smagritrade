import 'package:flutter/material.dart';
import '../../../models/Farm.dart';
import 'package:client/src/shared/constants.dart';
import '../../../models/sensor.dart';
import '../../../services/SensorService.dart'; // Adjust the import path as per your project structure

class FarmDetailsPage extends StatefulWidget {
  final Farm farm;

  FarmDetailsPage({required this.farm});

  @override
  State<FarmDetailsPage> createState() => _FarmDetailsPageState();
}

class _FarmDetailsPageState extends State<FarmDetailsPage> {
  final SensorService _sensorService =SensorService();
  late Stream<SensorData> _sensorDataStream;


  @override
  void initState() {
    super.initState();
    _sensorDataStream = _sensorService.getSensorData;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background_color,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.navigate_before,
            color: Colors.black,
            size: 30,
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        elevation: 0,
        backgroundColor: background_color,
      ),
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.network(
              widget.farm.farmImage,
              width: double.infinity,
              height: 350,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 300,
            left: 10,
            right: 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSensorDataWidgets(), // Display sensor data widgets
                SizedBox(height: 15),
                Text(
                  "OVERALL",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 20),
                _buildOverallDataWidgets(), // Display overall farm data
                SizedBox(height: 15),
             ],
            ),
          ),
        ],
      ),
    );
  }

Widget _buildSensorDataWidgets() {
  return StreamBuilder<SensorData>(
    stream: _sensorDataStream,
    builder: (context, snapshot) {
      if (snapshot.hasData) {
        final sensorData = snapshot.data!;
        return Column(
          children: [
            Row(
              children: [
                _buildSensorDataWidget("Temperature", "${sensorData.temperature}°C"),
                Spacer(),
                _buildSensorDataWidget("Soil Moisture", "${sensorData.soilMoisture}%"),
                Spacer(),
                _buildSensorDataWidget("Humidity", "${sensorData.humidity}%"),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Spacer(),
               _buildSensorDataWidget("Water Level", "${sensorData.waterLevel}%"),
                Spacer(),
                _buildSensorDataWidget("Soil Fertility", "${sensorData.soilMoisture}%"),
                Spacer(),
              ],
            ),
          ],
        );
      } else if (snapshot.hasError) {
        return Text('Error: ${snapshot.error}');
      } else {
        return CircularProgressIndicator(); // Or any loading indicator
      }
    },
  );
}

  Widget _buildSensorDataWidget(String title, String value) {
    return Container(
      height: MediaQuery.of(context).size.width / 3.3,
      width: MediaQuery.of(context).size.width / 3.3,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        border: Border.all(
          color: primaryColor,
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 7, top: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                title,
                style: contTitle,
              ),
            ),
            SizedBox(height: 15),
            Center(
              child: Text(
                value,
                style: contPercentage,
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildOverallDataWidgets() {
    return Row(
      children: [
        _buildOverallDataWidget("Name", widget.farm.name),
        Spacer(),
        _buildOverallDataWidget("Size", "${widget.farm.size} hectares"),
      ],
    );
  }

  Widget _buildOverallDataWidget(String title, String value) {
    return Container(
      height: 50,
      width: 150,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        border: Border.all(
          color: primaryColor,
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Card(
            elevation: 2,
            shape: CircleBorder(),
            child: SizedBox(
              width: 50,
              height: 50,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: background_color,
                ),
                child: Icon(
                  Icons.edit,
                ),
              ),
            ),
          ),
          Center(
            child: Text(
              value,
              style: contTitle.copyWith(fontSize: 15),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

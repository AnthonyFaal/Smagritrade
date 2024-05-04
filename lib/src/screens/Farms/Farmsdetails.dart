import 'package:client/src/shared/constants.dart';
import 'package:flutter/material.dart';
import '../../Models/FarmModel.dart';

class FarmDetailsPage extends StatelessWidget {
  final Farm farm;

  FarmDetailsPage({required this.farm});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background_color,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.navigate_before,
          color: Colors.black,
          size: 30,), 
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        elevation: 0,
        backgroundColor: background_color,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
            Image.network(
            farm.farmImage,
            width: double.infinity,
            height: 400,
            fit: BoxFit.cover,
          ),
          
          Text(
            'Farm Name: ${farm.name}',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text(
            'Size: ${farm.size}',
            style: TextStyle(fontSize: 18),
          ),
          SizedBox(height: 10),
          Text(
            'Location: ${farm.location}',
            style: TextStyle(fontSize: 18),
          ),
          SizedBox(height: 10),
          Text(
            'Date: ${farm.date}',
            style: TextStyle(fontSize: 18),
          ),
          SizedBox(height: 10),
        
        ],
      ),
    );
  }
}

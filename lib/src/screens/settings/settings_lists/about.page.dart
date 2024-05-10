import 'package:flutter/material.dart';
import '../../../shared/constants.dart';


class AboutPage extends StatelessWidget {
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
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome to Smagritrade',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Text(
              'About Our App:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Our app is designed to simplify farm management by providing farmers with real-time information and tools to monitor their farms remotely. With our app, farmers can easily track and manage various aspects of their farm operations, including weather data, irrigation schedules, crop information, and soil nutrient levels.',
              style: TextStyle(
                fontSize: 16,
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Key Features:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              '- Real-time weather data tracking to help farmers make informed decisions about their farm activities.',
              style: TextStyle(
                fontSize: 16,
              ),
            ),
            Text(
              '- Easy-to-use interface for managing and tracking crop-related information, including planting and harvesting dates.',
              style: TextStyle(
                fontSize: 16,
              ),
            ),
            Text(
              '- Soil nutrient level tracking to ensure crops receive the necessary nutrients for optimal growth and yield.',
              style: TextStyle(
                fontSize: 16,
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Contact Us:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'If you have any questions, suggestions, or feedback, feel free to contact us:',
              style: TextStyle(
                fontSize: 16,
              ),
            ),
            SizedBox(height: 8),
            Text(
              '- Email: ideationaxis@gmail.com',
              style: TextStyle(
                fontSize: 16,
              ),
            ),
            Text(
              '- Phone: +233******',
              style: TextStyle(
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


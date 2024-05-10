import 'package:flutter/material.dart';

import '../../../shared/constants.dart';

class NotificationsPage extends StatelessWidget {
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
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Notification Settings',
              style: TextStyle(
                fontSize: 24.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20.0),
            ListTile(
              title: Text('Push Notifications'),
              subtitle: Text('Enable or disable push notifications'),
              leading: Icon(Icons.notifications_active),
              onTap: () {
                // Add functionality to toggle push notifications
              },
            ),
            ListTile(
              title: Text('Email Notifications'),
              subtitle: Text('Manage email notification preferences'),
              leading: Icon(Icons.email),
               onTap: () {
                // Add functionality to manage email notifications
              },
            ),
            ListTile(
              title: Text('SMS Notifications'),
              subtitle: Text('Manage SMS notification preferences'),
              leading: Icon(Icons.sms),
              onTap: () {
                // Add functionality to manage SMS notifications
              },
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:client/src/screens/Analytics/Analytics.page.dart';
import 'package:client/src/screens/Feed/FeedPage.dart';
import 'package:flutter/material.dart';
import '../home/Home.Page.dart';
import '../settings/Settings.page.dart';

class BottomNavScreen extends StatefulWidget {
   final String userEmail;
   final String uid;

  BottomNavScreen({required this.userEmail, required this.uid});
  @override
  _BottomNavScreenState createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int _selectedIndex = 0;
//Text("Welcome, ${widget.userEmail.isNotEmpty ? widget.userEmail[0].toUpperCase() + widget.userEmail.substring(1) : ''}"),

  final List<Widget> _screens = [
    HomeScreen(),
    FeedPage(),
    AnalyticsScreen(),
    SettingsScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          canvasColor: Colors.white, // Set the background color of the navigation bar
        ),
        child: BottomNavigationBar(
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.feed_outlined),
              label: 'Feed',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.analytics),
              label: 'Analytics',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          selectedItemColor: Colors.green, // Set the color of the active button
          unselectedItemColor: Colors.black, // Set the color of the inactive buttons
        ),
      ),
    );
  }
}
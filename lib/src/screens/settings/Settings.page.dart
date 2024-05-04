import 'package:client/src/screens/auth/Signin.Page.dart';
import 'package:client/src/services/AuthService.dart';
import 'package:client/src/shared/constants.dart';
import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final FirebaseAuthService _auth = FirebaseAuthService();
 double spacer=10;
  Future<void> _handleLogout() async {
    try {
      await _auth.signOut();
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => LoginScreen(),
        ),
      );
    } catch (e) {
      print('Error during logout: $e');
      // Handle error here
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background_color,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: background_color,
        title: Text(
          'Settings',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Container(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 30),
                child: Container(
                  height: 40,
                  width: MediaQuery.of(context).size.width * 0.9,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: TextFormField(
                    decoration: InputDecoration(
                      hintText: 'search for settings',
                      hintStyle: TextStyle(
                        fontSize: 20,
                      ),
                      prefixIcon: GestureDetector(
                        onTap: () {},
                        child: Icon(Icons.search_outlined),
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 16.0),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              ListTile(
                leading: Icon(Icons.person_2_outlined,
                  size: 30,
                  color: Colors.black,),
                  trailing: Icon(Icons.navigate_next,
                  size: 40,
                  color: Colors.black,), 
                title: Text('Account'),
                onTap: () {
                 
                },
              ),
               SizedBox(height: spacer),
              ListTile(
                leading: Icon(Icons.notifications_outlined,
                  size: 30,
                  color: Colors.black,),
                trailing: Icon(Icons.navigate_next,
                  size: 40,
                  color: Colors.black,),
                title: Text('Notifications'),
                onTap: () {
                 
                },
              ),
               SizedBox(height: spacer),
              ListTile(
                leading: Icon(Icons.security_outlined,
                  size: 30,
                  color: Colors.black,),
                trailing: Icon(Icons.navigate_next,
                  size: 40,
                  color: Colors.black,),
                title: Text('Security and Privacy'),
                onTap: () {
                 
                },
              ),
               SizedBox(height: spacer),
              ListTile(
                leading: Icon(Icons.headset_mic_outlined,
                  size: 30,
                  color: Colors.black,),
                trailing: Icon(Icons.navigate_next,
                  size: 40,
                  color: Colors.black,),
                title: Text('Help and Support'),
                onTap: () {
                 
                },
              ),
               SizedBox(height: spacer),
              ListTile(
                leading: Icon(Icons.help_outline,
                  size: 30,
                  color: Colors.black,),
                trailing: Icon(Icons.navigate_next,
                  size: 40,
                  color: Colors.black,),
                title: Text('About'),
                onTap: () {
                
                },
              ),
              Expanded(child: SizedBox()),  // Added Expanded widget to push logout to bottom
              ListTile(
                leading: Icon(Icons.logout),
                title: Text('Logout'),
                onTap: _handleLogout,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

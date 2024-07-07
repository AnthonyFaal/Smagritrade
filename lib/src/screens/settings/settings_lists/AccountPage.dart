import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
//import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import 'dart:io';
import '../../../services/AuthService.dart';
import '../../../services/ProfileService.dart';
import '../../../shared/constants.dart';
import '../../../widgets/custom_button.dart';

class AccountPage extends StatefulWidget {
  @override
  _AccountPageState createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  String _profileImageUrl = 'https://via.placeholder.com/150'; // Placeholder image URL

  String? _email;

  FirebaseAuthService _authService = FirebaseAuthService();
  ProfileService _profileService = ProfileService();

  @override
  void initState() {
    super.initState();
    _getCurrentUserEmail();
    _loadProfileImage(); // Load profile image URL from database upon app startup
  }

  // Fetch current user's email
  Future<void> _getCurrentUserEmail() async {
    String? email = await _authService.getCurrentUserEmail();
    setState(() {
      _email = email;
    });
  }

  // Load profile image URL from database
  Future<void> _loadProfileImage() async {
    String? userId = await _authService.getCurrentUserId();
    if (userId != null) {
      String? imageUrl = await _profileService.getProfileImageUrl(userId);
      if (imageUrl != null) {
        setState(() {
          _profileImageUrl = imageUrl;
        });
      }
    }
  }

  Future<void> _uploadProfileImage() async {
    final picker = ImagePicker();
    try {
      final pickedImage = await picker.pickImage(source: ImageSource.gallery, imageQuality: 50);

      if (pickedImage != null) {
        final imageFile = File(pickedImage.path);

        // Call uploadProfileImage from ProfileService
        final imageUrl = await _profileService.uploadProfileImage(imageFile);

        if (imageUrl != null) {
          setState(() {
            _profileImageUrl = imageUrl;
          });
        }
      }
    } catch (e) {
      print('Image upload error: $e');
    }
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
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              'Account Settings',
              style: TextStyle(
                fontSize: 24.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20.0),
            GestureDetector(
              onTap: _uploadProfileImage,
              child: CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(_profileImageUrl),
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 15,
                    child: Icon(
                      Icons.edit,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20.0),
            _email != null
                ? Text(
              '$_email',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black54,
              ),
            )
                : CircularProgressIndicator(), // Display loading indicator while email is being fetched
            SizedBox(height: 20.0),
            ListTile(
              title: Text('Change Password'),
              subtitle: Text('Change your account password'),
              leading: Icon(Icons.lock),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 20),
                TextField(
                  controller: newPasswordController,
                  decoration: InputDecoration(
                    hintText: 'New Password',
                  ),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: confirmPasswordController,
                  decoration: InputDecoration(
                    hintText: 'Confirm Password',
                  ),
                ),
                SizedBox(height: 20),
                CustomButton(
                  text: "Update",
                  onPressed: () async {
                    String newPassword = newPasswordController.text;
                    String confirmPassword = confirmPasswordController.text;

                    // Validate if passwords match
                    if (newPassword == confirmPassword) {
                      try {
                        // Update password
                        await _authService.updatePassword(newPassword);
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text('Password updated successfully'),
                        ));
                      } catch (e) {
                        if (e.toString().contains('requires-recent-login')) {
                          // Show error message if requires-recent-login error occurs
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                title: Text('Authentication Required'),
                                content: Text('Please log in again to update your password.'),
                                actions: [
                                  TextButton(
                                    child: Text('OK'),
                                    onPressed: () {
                                      // Redirect the user to the login screen or perform necessary authentication steps
                                      // Once the user has successfully logged in, you can retry the password update
                                      Navigator.of(context).pop();
                                    },
                                  ),
                                ],
                              );
                            },
                          );
                        } else {
                          // Show generic error message
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text('Error updating password: $e'),
                          ));
                        }
                      }
                    } else {
                      // Show error message if passwords do not match
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text('Passwords do not match'),
                      ));
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

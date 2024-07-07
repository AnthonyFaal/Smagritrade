import 'dart:io';
import 'dart:typed_data';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image/image.dart';
import 'AuthService.dart';
import '../models/Profile.dart';

class ProfileService {
  final DatabaseReference _profileRef = FirebaseDatabase.instance.ref().child('profiles');
  final FirebaseAuthService _authService = FirebaseAuthService();

  Future<String?> uploadProfileImage(File imageFile) async {
  try {
    final imageBytes = await imageFile.readAsBytes();
    final image = decodeImage(imageBytes)!;
    final compressedImage = encodeJpg(image, quality: 80);

    String? userId = await _authService.getCurrentUserId();

    // Await the stream and access the ProfileModel
    ProfileModel? existingProfile = await getProfileByUserId(userId ?? '').first;

    if (existingProfile != null && existingProfile.imageUrl != null && existingProfile.imageUrl!.isNotEmpty) {
      await _updateProfileImage(userId, compressedImage);
    } else {
      await _addProfileImage(userId, compressedImage);
    }

    return await getProfileImageUrl(userId ?? '');
  } catch (e) {
    print('Error uploading profile image: $e');
    return null;
  }
}

  Future<void> _addProfileImage(String? userId, Uint8List compressedImage) async {
    try {
      String imageName = DateTime.now().millisecondsSinceEpoch.toString();
      Reference ref = FirebaseStorage.instance.ref().child('profiles/$userId/$imageName.jpg');
      UploadTask uploadTask = ref.putData(compressedImage);
      TaskSnapshot snapshot = await uploadTask.whenComplete(() {});
      String downloadUrl = await snapshot.ref.getDownloadURL();

      await _profileRef.child(userId ?? '').set({
        'imageUrl': downloadUrl,
      });
    } catch (e) {
      print('Error adding profile image: $e');
      rethrow;
    }
  }

  Future<void> _updateProfileImage(String? userId, Uint8List compressedImage) async {
    try {
      String imageName = DateTime.now().millisecondsSinceEpoch.toString();
      Reference ref = FirebaseStorage.instance.ref().child('profiles/$userId/$imageName.jpg');
      UploadTask uploadTask = ref.putData(compressedImage);
      TaskSnapshot snapshot = await uploadTask.whenComplete(() {});
      String downloadUrl = await snapshot.ref.getDownloadURL();

      await _profileRef.child(userId ?? '').update({
        'imageUrl': downloadUrl,
      });
    } catch (e) {
      print('Error updating profile image: $e');
      rethrow;
    }
  }

  Future<String?> getProfileImageUrl(String userId) async {
  try {
    DatabaseEvent event = await _profileRef.child(userId).once();
    DataSnapshot snapshot = event.snapshot;
    Map<dynamic, dynamic>? value = snapshot.value as Map<dynamic, dynamic>?;
    if (value != null && value['imageUrl'] != null) {
      return value['imageUrl'];
    } else {
      return null;
    }
  } catch (e) {
    print('Error getting profile image URL: $e');
    return null;
  }
}


Stream<ProfileModel?> getProfileByUserId(String userId) {
  return _profileRef.child(userId).onValue.map((event) {
    if (event.snapshot.value != null) {
      Map<dynamic, dynamic>? value = event.snapshot.value as Map<dynamic, dynamic>?;
      return ProfileModel.fromSnapshot(value, userId);
    } else {
      return null;
    }
  }).handleError((error) {
    print('Error getting profile: $error');
    return null;
  });
}

}

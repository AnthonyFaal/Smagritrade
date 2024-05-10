import 'dart:io';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../models/FarmModel.dart';
import 'AuthService.dart';
import 'package:image/image.dart';

class FarmService {
 final DatabaseReference _farmsRef = FirebaseDatabase.instance.reference().child('farms');
  final FirebaseAuthService _authService = FirebaseAuthService();

 Future<String> uploadImageToFirebase(File imageFile) async {
  try {
    // Convert image to JPEG format
    final imageBytes = await imageFile.readAsBytes();
    final image = decodeImage(imageBytes)!;
    final compressedImage = encodeJpg(image, quality: 80); // Adjust quality as needed

    // Create a unique image name using milliseconds since epoch
    String? userId = await _authService.getCurrentUserId();
    String imageName = DateTime.now().millisecondsSinceEpoch.toString();
    
    // Upload the compressed image to Firebase Storage
    Reference ref = FirebaseStorage.instance.ref().child('farms/$userId/$imageName.jpg');
    UploadTask uploadTask = ref.putData(compressedImage);

    // Wait for the upload to complete
    TaskSnapshot snapshot = await uploadTask.whenComplete(() {});
    String downloadUrl = await snapshot.ref.getDownloadURL();
    return downloadUrl;
  } catch (e) {
    print('Error uploading image to Firebase Storage: $e');
    throw e;
  }
}

  
  Future<void> addFarm(String farmImage, String name, String size, String location) async {
    try {
      String? userId = await _authService.getCurrentUserId();
      String date = DateTime.now().toString();

      await _farmsRef.push().set({
        'uid': userId,
        'farmImage': farmImage,
        'name': name,
        'size': size,
        'location': location,
        'date': date,
      });
    } catch (e) {
      print('Error adding farm: $e');
      rethrow;
    }
  }

 Stream<List<Farm>> getFarmsByUserId(String userId, {int limit = 10}) {
  return _farmsRef
      .orderByChild('uid')
      .equalTo(userId)
      .limitToFirst(limit)
      .onValue
      .map((event) {
    final farmsMap =
        Map<String, dynamic>.from(event.snapshot.value as Map<dynamic, dynamic>? ?? {});
    return farmsMap.entries.map((entry) {
      // Parse the date string into a DateTime object
      DateTime date = DateTime.parse(entry.value['date']);
      return Farm(
        farmId: entry.key,
        uid: entry.value['uid'] ?? '',
        farmImage: entry.value['farmImage'] ?? '',
        name: entry.value['name'] ?? '',
        size: entry.value['size'] ?? '',
        location: entry.value['location'] ?? '',
        date: date, // Assign the parsed DateTime object
      );
    }).toList();
  }).handleError((error) {
    print('Error fetching farmList: $error');
    return []; // Return an empty list in case of error
  }); 
}

Future<void> updateFarm(String farmId, String farmImage, String name, String size, String location) async {
  try {
    await _farmsRef.child(farmId).update({
      'farmImage': farmImage,
      'name': name,
      'size': size,
      'location': location,
    });
    print('Farm updated successfully.');
  } catch (e) {
    print('Error updating farm: $e');
    // Handle error
  }
}

  Future<void> deleteFarm(String farmId) async {
    try {
      await _farmsRef.child(farmId).remove();
    } catch (e) {
      print('Error deleting farm: $e');
      // Handle error
    }
  }

}


//Sensor data 

class SensorService {
  final databaseReference = FirebaseDatabase.instance.reference();

  Stream<SensorData> getSensorData() {
    try {
      return databaseReference.child('your_path_to_data').onValue.map((event) {
        final Map<String, dynamic>? dataMap = event.snapshot.value as Map<String, dynamic>?;

        if (dataMap != null) {
          return SensorData.fromJson(dataMap);
        } else {
          throw Exception('Snapshot value is null');
        }
      });
    } catch (e) {
      print('Error fetching sensor data: $e');
      throw e;
    }
  }
}
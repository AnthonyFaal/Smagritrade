import 'dart:convert';
import 'dart:io';
import 'package:client/src/shared/constants.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import 'package:image_picker/image_picker.dart';

import '../../models/FeedModel.dart';
import '../../services/AuthService.dart';
import '../../services/FeedServices.dart';

class AnalyticsScreen extends StatefulWidget {
  @override
  _AnalyticsScreenState createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
    final FirebaseAuthService _authService = FirebaseAuthService();
  File? _image;
  final picker = ImagePicker();
  String? _prediction;
  String? _article;
  bool _isLoading = false;

  Future<void> _pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    setState(() {
      if (pickedFile != null) {
        _image = File(pickedFile.path);
      } else {
        print('Take a photo to make a prediction.');
      }
    });
  }

Future<void> _uploadImage(File imageFile) async {
  setState(() {
    _isLoading = true;
  });

  final mimeTypeData = lookupMimeType(imageFile.path, headerBytes: [0xFF, 0xD8])?.split('/');
  final imageUploadRequest = http.MultipartRequest(
    'POST',
    Uri.parse('https://cocoa-sjvlpiiqva-uc.a.run.app/predict/'),
  );

  final file = await http.MultipartFile.fromPath(
    'file',
    imageFile.path,
    contentType: MediaType(mimeTypeData![0], mimeTypeData[1]),
  );

  imageUploadRequest.files.add(file);
  imageUploadRequest.headers['Accept'] = 'application/json';

  try {
    final streamedResponse = await imageUploadRequest.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final responseData = json.decode(response.body);
      setState(() {
        _prediction = responseData['prediction'];
        _article = responseData['article'];
      });

      // Save to Firebase
      if (_prediction != null) {
        String? userId = await _authService.getCurrentUserId();
        if (userId != null) {
          Feed feed = Feed(
            uid: userId,
            feedId: DateTime.now().millisecondsSinceEpoch.toString(),
            plantImageUrl: imageFile.path,
            prediction: _prediction!,
            article: _article ?? '', // Provide a default value if article can be null
            date: DateTime.now(),
          );
          await FeedService().createFeed(feed);
        } else {
          print('User ID is null.');
        }
      }
    } else {
      print('Failed to get prediction. Status code: ${response.statusCode}');
    }
  } catch (e) {
    print('Error uploading image: $e');
  } finally {
    setState(() {
      _isLoading = false;
    });
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background_color,
      appBar: AppBar(
        title: Text('Analytics Screen',
        style: TextStyle(color: Colors.white),),
        centerTitle: true,
      backgroundColor: primaryColor,),
    
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _image == null
                ? Text(
                    'No image selected.',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  )
                : Image.file(
                    _image!,
                    width: double.infinity,
                    height: 300,
                    fit: BoxFit.cover,
                  ),
            SizedBox(height: 20),
            _image == null
                ? SizedBox.shrink() // Hide button if no image is selected
                : _isLoading
                    ? CircularProgressIndicator()
                    : ElevatedButton.icon(
                        onPressed: () async {
                          if (_image != null) {
                            await _uploadImage(_image!);
                          }
                        },
                        icon: Icon(Icons.cloud_upload),
                        label: Text('Upload Image'),
                      ),
            SizedBox(height: 20),
            _prediction == null
                ? Container()
                : Card(
                    elevation: 2,
                    margin: EdgeInsets.symmetric(vertical: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Prediction:',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            _prediction!,
                            style: TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  ),
            _article == null
                ? Container()
                : Card(
                    elevation: 2,
                    margin: EdgeInsets.symmetric(vertical: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Article:',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            _article!,
                            style: TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _pickImage,
        backgroundColor: primaryColor,
        child: Icon(Icons.add_a_photo, color: Colors.white,),
      ),
    );
  }
}

import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import '../models/analytics.dart';

class AnalyticsService {
  Future<PredictionResponse> uploadImage(File imageFile) async {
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

    final streamedResponse = await imageUploadRequest.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final responseData = json.decode(response.body);
      return PredictionResponse.fromJson(responseData);
    } else {
      throw Exception('Failed to get prediction. Status code: ${response.statusCode}');
    }
  }
}
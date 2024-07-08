import 'dart:io';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../models/FeedModel.dart';
import 'AuthService.dart';

class FeedService {
  final DatabaseReference _dbRef = FirebaseDatabase.instance.ref().child('feeds');
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final FirebaseAuthService _authService = FirebaseAuthService();

Future<void> createFeed(Feed feed) async {
  try {
    String? userId = await _authService.getCurrentUserId();
    String fileName = 'plantImages/${feed.feedId}.jpg';
    File imageFile = File(feed.plantImageUrl);

    // Upload image to Firebase Storage
    TaskSnapshot uploadTask = await _storage.ref().child(fileName).putFile(imageFile);
    String imageUrl = await uploadTask.ref.getDownloadURL();

    // Save feed details to Firebase Realtime Database
    await _dbRef.child(feed.feedId).set({
      'uid': userId,
      'plantImage': imageUrl,
      'prediction': feed.prediction,
      'article': feed.article,
      'date': feed.date.toIso8601String(),
    });
  } catch (e) {
    throw Exception('Error creating feed: $e');
  }
}

  Future<List<Feed>> getFeedsByUserId(String uid) async {
    try {
      DatabaseEvent event = await _dbRef.orderByChild('uid').equalTo(uid).once();
      DataSnapshot snapshot = event.snapshot;
      if (snapshot.value != null) {
        Map<dynamic, dynamic> feedsMap = snapshot.value as Map<dynamic, dynamic>;
        List<Feed> feeds = feedsMap.entries.map((entry) {
          final key = entry.key;
          final data = entry.value as Map<dynamic, dynamic>;
          return Feed(
            uid: data['uid'],
            feedId: key,
            plantImageUrl: data['plantImage'], 
            prediction: data['prediction'],
            article: data['article'],
            date: DateTime.parse(data['date']),
          );
        }).toList();
        return feeds;
      } else {
        return [];
      }
    } catch (e) {
      throw Exception('Error fetching feeds: $e');
    }
  }

  Future<void> deleteFeed(String feedId) async {
    try {
      await _storage.ref().child('plantImages/$feedId.jpg').delete();
      await _dbRef.child(feedId).remove();
    } catch (e) {
      throw Exception('Error deleting feed: $e');
    }
  }
}


import 'package:firebase_database/firebase_database.dart';

class Feed {
  final String uid;
  final String feedId;
  final String plantImageUrl; 
  final String prediction;
  final String article;
  final DateTime date;

  Feed({
    required this.uid,
    required this.feedId,
    required this.plantImageUrl, 
    required this.prediction,
    required this.article,
    required this.date,
  });

  
  factory Feed.fromSnapshot(DataSnapshot snapshot) {
    final data = snapshot.value as Map<dynamic, dynamic>? ?? {};
    return Feed(
      feedId: snapshot.key ?? '',
      uid: data['uid'] ?? '',
      plantImageUrl: data['plantImage'] ?? '', // Updated field name
      prediction: data['prediction'] ?? '',
      article: data['article'] ?? '',
      date: DateTime.parse(data['date'] ?? ''),
    );
  }
}


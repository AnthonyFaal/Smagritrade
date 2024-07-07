class ProfileModel {
  final String? uid;
  final String? imageUrl;
 

  ProfileModel({
    this.uid,
    this.imageUrl,
   
  });

  // Convert data from Firebase snapshot to ProfileModel object
  factory ProfileModel.fromSnapshot(Map<dynamic, dynamic>? snapshot, String id) {
    if (snapshot == null) return ProfileModel();

    return ProfileModel(
      uid: id,
      imageUrl: snapshot['imageUrl'] ?? '',
    );
  }

  // Convert ProfileModel object to a map for Firebase database
  Map<String, dynamic> toMap() {
    return {
      'imageUrl': imageUrl,
      
    };
  }
}

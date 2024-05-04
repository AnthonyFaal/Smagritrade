import 'package:firebase_auth/firebase_auth.dart';
import '../Models/UserModel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FirebaseAuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final String _loggedInKey = 'isLoggedIn';

  // Sign up with email and password
  Future<UserModel?> signUpWithEmailAndPassword(String email, String password, String contact) async {
    try {
      UserCredential userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      UserModel? user = _userFromFirebaseUser(userCredential.user, contact);
      await _setLoggedIn(true); // Set isLoggedIn to true
      return user;
    } catch (e) {
      print('Error during sign up: $e');
      return null;
    }
  }

  // Sign in with email and password
  Future<UserModel?> signInWithEmailAndPassword(String email, String password) async {
    try {
      UserCredential userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      UserModel? user = _userFromFirebaseUser(userCredential.user);
      await _setLoggedIn(true); // Set isLoggedIn to true
      return user;
    } catch (e) {
      print('Error during sign in: $e');
      return null;
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      await _firebaseAuth.signOut();
      await _setLoggedIn(false); // Set isLoggedIn to false
    } catch (e) {
      print('Error during sign out: $e');
    }
  }

  // Create a UserModel object from a FirebaseUser object
  UserModel? _userFromFirebaseUser(User? firebaseUser, [String? contact]) {
    if (firebaseUser == null) {
      return null;
    }
    return UserModel(
      uid: firebaseUser.uid,
      email: firebaseUser.email ?? '',
      contact: contact ?? '',
    );
  }

  // Get current user ID
  Future<String?> getCurrentUserId() async {
    User? currentUser = _firebaseAuth.currentUser;
    return currentUser?.uid;
  }

    String? getCurrentUserEmail() {
      return _firebaseAuth.currentUser?.email;
    }
  // Helper method to set the isLoggedIn value in SharedPreferences
  Future<void> _setLoggedIn(bool isLoggedIn) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loggedInKey, isLoggedIn);
  }


}
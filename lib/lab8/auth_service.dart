import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn? _googleSignIn = kIsWeb ? null : GoogleSignIn();

  //google sign in
  Future<User?> signInWithGoogle() async {
  try {
    // Web
    if (kIsWeb) {
      GoogleAuthProvider googleProvider = GoogleAuthProvider();

      UserCredential userCredential =
          await _auth.signInWithPopup(googleProvider);

      return userCredential.user;
    }

    // Android
    else {
      final googleUser = await _googleSignIn!.signIn();

      if (googleUser == null) {
        print("Google Sign-In cancelled.");
        return null;
      }

      final googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential =
          await _auth.signInWithCredential(credential);

      print("Google Sign-In successful!");
      print("User: ${userCredential.user?.email}");

      return userCredential.user;
    }
  } catch (e) {
    print("Google Sign-In Error: $e");
    return null;
  }
}

  //register email and password
  Future<User?> registerWithEmail(String email, String password) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      return userCredential.user;
    }catch (e) {
      print("Error: $e");
      return null;
    }
  }

  //Login with email and password
  Future<User?> signInWithEmail(String email, String password) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(email: email, password: password);
      return userCredential.user;
    }catch (e) {
      print("Error: $e");
      return null;
    }
  }

  // Forgot Password
Future<bool> forgotPassword(String email) async {
  try {
    await _auth.sendPasswordResetEmail(email: email);
    return true;
  } catch (e) {
    print("Forgot Password Error: $e");
    return false;
  }
}

  //Sign Out

  Future<User?> signOut() async {
     if (!kIsWeb) {
    await _googleSignIn?.signOut();
  }

  await _auth.signOut();
  }

  Stream<User?> get userStream => _auth.authStateChanges();
}
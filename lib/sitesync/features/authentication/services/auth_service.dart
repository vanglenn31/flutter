
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Handles user login
  Future<String?> login(String email, String password) async {
  try {
    await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    return null;
  } on FirebaseAuthException catch (e) {
    switch (e.code) {
      case 'invalid-email':
        return 'Please enter a valid email address.';

      case 'user-not-found':
        return 'No account found with this email.';

      case 'wrong-password':
        return 'Incorrect password. Please try again.';

      case 'invalid-credential':
        return 'Incorrect email or password.';

      case 'user-disabled':
        return 'This account has been disabled.';

      case 'network-request-failed':
        return 'Please check your internet connection.';

      default:
        return 'Login failed: ${e.message}';
    }
  } catch (e) {
    print('Login error: $e');
    return 'Something went wrong while logging in.';
  }
}

  // Handles user registration
  
Future<String?> register({
  required String firstName,
  required String middleInitial,
  required String lastName,
  required String companyName,
  required String email,
  required String password,
}) async {
  try {
    // 1. Create the Firebase Authentication account
    UserCredential credential =
        await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    String uid = credential.user!.uid;

    // 2. Generate a unique company document ID
    DocumentReference companyRef =
        _firestore.collection('companies').doc();

    String companyId = companyRef.id;

    // 3. Prepare the Firestore batch
    WriteBatch batch = _firestore.batch();

    // 4. Create the company document
    batch.set(companyRef, {
      'companyId': companyId,
      'companyName': companyName,
      'createdBy': uid,
      'createdAt': FieldValue.serverTimestamp(),
    });

    // 5. Create the administrator's user document
    DocumentReference userRef =
        _firestore.collection('users').doc(uid);

    batch.set(userRef, {
      'uid': uid,
      'firstName': firstName,
      'middleInitial': middleInitial,
      'lastName': lastName,
      'companyName': companyName,
      'companyId': companyId,
      'email': email,
      'role': 'admin',
      'createdAt': FieldValue.serverTimestamp(),
    });

    // 6. Save both Firestore documents
    await batch.commit();

    return null;
  } on FirebaseAuthException catch (e) {
    switch (e.code) {
      case 'email-already-in-use':
        return 'This email is already registered.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'weak-password':
        return 'Your password is too weak.';
      case 'network-request-failed':
        return 'Please check your internet connection.';
      default:
        return 'Registration failed: ${e.message}';
    }
  } catch (e) {
    print('Registration error: $e');
    return 'Something went wrong while creating your account.';
  }
}

}
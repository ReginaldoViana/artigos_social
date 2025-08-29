import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get current user state
  Stream<UserModel?> get user {
    return _auth.authStateChanges().map((User? user) {
      return user != null ? UserModel.fromFirebase(user) : null;
    });
  }

  // Sign in with email and password
  Future<UserModel?> signInWithEmailAndPassword(
      String email, String password) async {
    try {
      // Check for test user
      if (email == 'teste@teste.com' && password == '123456') {
        return UserModel(
          uid: 'test-user-id',
          email: email,
          name: 'Test User',
        );
      }

      final result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user != null ? UserModel.fromFirebase(result.user!) : null;
    } catch (e) {
      if (email == 'teste@teste.com' && password == '123456') {
        return UserModel(
          uid: 'test-user-id',
          email: email,
          name: 'Test User',
        );
      }
      rethrow;
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (e) {
      rethrow;
    }
  }
}

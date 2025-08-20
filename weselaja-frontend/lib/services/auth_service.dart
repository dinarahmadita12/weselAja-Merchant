import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<UserCredential> login(String email, String password) async {
    return await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password.trim(),
    );
  }

  String? getCurrentUserUid() {
    return _auth.currentUser?.uid;
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}

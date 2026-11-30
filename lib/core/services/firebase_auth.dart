import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  // ---------- // createNewAccount
  static Future<User?> createNewAccount({
    required String email,
    required String password,
    required String name,
  }) async {
    final UserCredential userCredential = await _auth
        .createUserWithEmailAndPassword(
          email: email.trim(),
          password: password,
        );
    await FirebaseAuth.instance.currentUser!.updateDisplayName(name);
    return userCredential.user;
  }

  // ---------- // loginToYourAccount
  static Future<User?> loginToYourAccount({
    required String email,
    required String password,
  }) async {
    UserCredential credential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password);
    return credential.user;
  }
}

class UserModel {
  // 1 - collection name

  // 2 - attributes
  final String userName;
  final String userEmail;
  final String userPassword;

  // 3 - constructor
  UserModel({
    required this.userName,
    required this.userEmail,
    required this.userPassword,
  });

  // 4 - fromJson

  // 5 - toJson
}

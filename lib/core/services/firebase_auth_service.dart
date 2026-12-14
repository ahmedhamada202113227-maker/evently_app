import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static bool _isGoogleSignInInitialized = false;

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

  // ---------- // loginWithGoogle
  static Future<User?> loginWithGoogle({
    String? clientId,
    String? serverClientId,
  }) async {
    if (kIsWeb) {
      final UserCredential userCredential =
          await _auth.signInWithPopup(GoogleAuthProvider());
      return userCredential.user;
    }

    if (!_isGoogleSignInInitialized) {
      await GoogleSignIn.instance.initialize(
        clientId: clientId,
        serverClientId: serverClientId,
      );
      _isGoogleSignInInitialized = true;
    }

    try {
      final GoogleSignInAccount googleUser =
          await GoogleSignIn.instance.authenticate();

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;
      final GoogleSignInClientAuthorization? authorization = await googleUser
          .authorizationClient
          .authorizationForScopes(const <String>['email']);

      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: authorization?.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential =
          await _auth.signInWithCredential(credential);
      return userCredential.user;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        return null;
      }
      rethrow;
    }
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

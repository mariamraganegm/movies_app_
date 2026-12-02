import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  Future<UserCredential> signInWithEmail({
    required String email,
    required String password,
  }) async {
    return await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<UserCredential> registerWithEmail({
    required String email,
    required String password,
  }) async {
    return await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<UserCredential?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleAccount = await _googleSignIn.signIn();
      if (googleAccount == null) {
        debugPrint('Google Sign-In cancelled by user or returned null.');
        return null;
      }

      final GoogleSignInAuthentication googleAuthentication =
      await googleAccount.authentication;

      final OAuthCredential oauthCredential = GoogleAuthProvider.credential(
        accessToken: googleAuthentication.accessToken,
        idToken: googleAuthentication.idToken,
      );

      final UserCredential userCredential =
      await _auth.signInWithCredential(oauthCredential);

      final User? currentUser = userCredential.user;
      if (currentUser != null) {
        await _ensureUserDocumentExists(currentUser);
      }

      return userCredential;
    } catch (e, stackTrace) {
      debugPrint('Google Sign-In error: $e');
      debugPrint('StackTrace: $stackTrace');
      rethrow;
    }
  }

  Future<void> _ensureUserDocumentExists(User currentUser) async {
    final userDocument =
    await _firestore.collection('users').doc(currentUser.uid).get();

    if (!userDocument.exists) {
      await saveUserData(
        uid: currentUser.uid,
        name: currentUser.displayName ?? '',
        email: currentUser.email ?? '',
        phone: currentUser.phoneNumber ?? '',
        avatarIndex: 0,
      );
    }
  }

  Future<void> saveUserData({
    required String uid,
    required String name,
    required String email,
    required String phone,
    required int avatarIndex,
  }) async {
    await _firestore.collection('users').doc(uid).set({
      'uid': uid,
      'name': name.trim(),
      'email': email.trim(),
      'phone': phone.trim(),
      'avatarIndex': avatarIndex,
    });
  }

  Future<void> sendPasswordReset({required String email}) async {
    await _auth.sendPasswordResetEmail(email: email.trim());
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }
}
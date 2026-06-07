import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  User? get currentUser => _auth.currentUser;

  @override
  Future<UserCredential?> signInWithEmail(String email, String password) async {
    try {
      return await _auth.signInWithEmailAndPassword(email: email, password: password);
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message ?? 'Sign in failed');
    }
  }

  @override
  Future<UserCredential?> signUpWithEmail(String email, String password, String name) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      if (cred.user != null) {
        await cred.user!.updateDisplayName(name);
        await _firestore.collection('users').doc(cred.user!.uid).set({
          'uid': cred.user!.uid,
          'email': email,
          'displayName': name,
          'createdAt': FieldValue.serverTimestamp(),
          'isGuest': false,
          'notificationsEnabled': true,
        });
      }
      return cred;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message ?? 'Registration failed');
    }
  }

  @override
  Future<UserCredential?> signInWithGoogle() async {
    try {
      final GoogleAuthProvider provider = GoogleAuthProvider();
      final cred = await _auth.signInWithPopup(provider);
      if (cred.user != null) {
        final doc = await _firestore.collection('users').doc(cred.user!.uid).get();
        if (!doc.exists) {
          await _firestore.collection('users').doc(cred.user!.uid).set({
            'uid': cred.user!.uid,
            'email': cred.user!.email,
            'displayName': cred.user!.displayName,
            'photoURL': cred.user!.photoURL,
            'createdAt': FieldValue.serverTimestamp(),
            'isGuest': false,
            'notificationsEnabled': true,
          });
        }
      }
      return cred;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message ?? 'Google sign in failed');
    }
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message ?? 'Failed to send reset email');
    }
  }

  @override
  Future<void> signOut() async {
    await _auth.signOut();
  }

  Future<UserCredential?> signInAnonymously() async {
    try {
      return await _auth.signInAnonymously();
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message ?? 'Guest sign in failed');
    }
  }
}

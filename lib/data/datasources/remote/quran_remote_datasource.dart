import 'package:cloud_firestore/cloud_firestore.dart';

class QuranRemoteDataSource {
  final FirebaseFirestore _firestore;

  QuranRemoteDataSource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  Future<void> saveBookmark(String uid, Map<String, dynamic> bookmark) async {
    await _firestore
        .collection('users')
        .doc(uid)
        .collection('quran_bookmarks')
        .add(bookmark);
  }

  Future<List<Map<String, dynamic>>> getBookmarks(String uid) async {
    final snapshot = await _firestore
        .collection('users')
        .doc(uid)
        .collection('quran_bookmarks')
        .orderBy('createdAt', descending: true)
        .get();
    return snapshot.docs.map((doc) {
      final data = doc.data();
      data['id'] = doc.id;
      return data;
    }).toList();
  }

  Future<void> removeBookmark(String uid, String bookmarkId) async {
    await _firestore
        .collection('users')
        .doc(uid)
        .collection('quran_bookmarks')
        .doc(bookmarkId)
        .delete();
  }

  Future<void> saveProgress(String uid, Map<String, dynamic> progress) async {
    await _firestore
        .collection('users')
        .doc(uid)
        .collection('quran_progress')
        .doc('current')
        .set(progress, SetOptions(merge: true));
  }

  Future<Map<String, dynamic>?> getProgress(String uid) async {
    final doc = await _firestore
        .collection('users')
        .doc(uid)
        .collection('quran_progress')
        .doc('current')
        .get();
    return doc.data();
  }
}

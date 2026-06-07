import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/prayer_log_model.dart';

class PrayerRemoteDataSource {
  final FirebaseFirestore _firestore;

  PrayerRemoteDataSource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  Future<void> syncPrayerLog(String uid, PrayerLogModel log) async {
    final dateKey =
        '${log.date.year}-${log.date.month.toString().padLeft(2, '0')}-${log.date.day.toString().padLeft(2, '0')}';
    await _firestore
        .collection('users')
        .doc(uid)
        .collection('prayer_logs')
        .doc(dateKey)
        .collection('entries')
        .add(log.toJson());
  }

  Future<List<PrayerLogModel>> fetchPrayerLogs(String uid, DateTime date) async {
    final dateKey =
        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    final snapshot = await _firestore
        .collection('users')
        .doc(uid)
        .collection('prayer_logs')
        .doc(dateKey)
        .collection('entries')
        .get();
    return snapshot.docs
        .map((doc) => PrayerLogModel.fromJson(doc.data()))
        .toList();
  }

  Future<void> updateDailyProgress(
      String uid, DateTime date, Map<String, dynamic> data) async {
    final dateKey =
        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    await _firestore
        .collection('users')
        .doc(uid)
        .collection('daily_progress')
        .doc(dateKey)
        .set(data, SetOptions(merge: true));
  }
}

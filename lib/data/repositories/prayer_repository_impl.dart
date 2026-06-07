import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/repositories/prayer_repository.dart';
import '../models/prayer_log_model.dart';

class PrayerRepositoryImpl implements PrayerRepository {
  final Box<PrayerLogModel> _logBox = Hive.box<PrayerLogModel>('prayer_logs');
  final Box _qazaBox = Hive.box('qaza_counts');

  @override
  Future<void> logPrayer(PrayerLogModel log) async {
    final key = "${log.date.year}-${log.date.month}-${log.date.day}_${log.prayerName}";
    await _logBox.put(key, log);
  }

  @override
  Future<List<PrayerLogModel>> getLogsForDate(DateTime date) async {
    final datePrefix = "${date.year}-${date.month}-${date.day}_";
    return _logBox.values.where((log) {
      final logKey = "${log.date.year}-${log.date.month}-${log.date.day}_";
      return logKey == datePrefix;
    }).toList();
  }

  @override
  Future<Map<String, int>> getQazaCount() async {
    return Map<String, int>.from(_qazaBox.toMap());
  }

  @override
  Future<void> updateQaza(String prayerName, int change) async {
    final current = _qazaBox.get(prayerName, defaultValue: 0) as int;
    await _qazaBox.put(prayerName, (current + change).clamp(0, 999999));
  }
}

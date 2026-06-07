import '../../data/models/prayer_log_model.dart';

abstract class PrayerRepository {
  Future<void> logPrayer(PrayerLogModel log);
  Future<List<PrayerLogModel>> getLogsForDate(DateTime date);
  Future<Map<String, int>> getQazaCount();
  Future<void> updateQaza(String prayerName, int change);
}

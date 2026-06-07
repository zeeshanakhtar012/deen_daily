import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:get/get.dart';

class AnalyticsService extends GetxService {
  late final FirebaseAnalytics _analytics;

  Future<AnalyticsService> init() async {
    _analytics = FirebaseAnalytics.instance;
    return this;
  }

  Future<void> logScreenView(String screenName) async {
    await _analytics.logScreenView(
      screenName: screenName,
      screenClass: screenName,
    );
  }

  Future<void> logEvent(String name, {Map<String, Object>? parameters}) async {
    await _analytics.logEvent(
      name: name,
      parameters: parameters,
    );
  }

  Future<void> logPrayerCompletion(String prayerName) async {
    await _analytics.logEvent(
      name: 'prayer_completed',
      parameters: <String, Object>{'prayer_name': prayerName},
    );
  }

  Future<void> logQuranRead(int surah, int ayah) async {
    await _analytics.logEvent(
      name: 'quran_read',
      parameters: <String, Object>{
        'surah': surah,
        'ayah': ayah,
      },
    );
  }

  Future<void> logGoalCompleted(String goalName) async {
    await _analytics.logEvent(
      name: 'goal_completed',
      parameters: <String, Object>{'goal_name': goalName},
    );
  }
}

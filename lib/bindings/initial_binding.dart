import 'package:get/get.dart';
import '../services/location_service.dart';
import '../services/prayer_time_service.dart';
import '../services/ai_service.dart';
import '../services/firebase_service.dart';
import '../services/notification_service.dart';
import '../services/audio_service.dart';
import '../services/adhan_service.dart';
import '../services/cache_service.dart';
import '../services/analytics_service.dart';
import '../core/network/network_info.dart';
import '../core/network/dio_client.dart';
import '../data/datasources/local/hive_manager.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() async {
    // Core Services
    await Get.putAsync(() => NetworkInfo().init());
    await Get.putAsync(() => DioClient().init());
    await Get.putAsync(() => HiveManager().init());

    // Firebase
    await Get.putAsync(() => FirebaseService().init());

    // Feature Services
    await Get.putAsync(() => LocationService().init());
    await Get.putAsync(() => PrayerTimeService().init());
    await Get.putAsync(() => AIService().init());
    await Get.putAsync(() => AudioService().init());
    await Get.putAsync(() => AdhanService().init());
    await Get.putAsync(() => NotificationService().init());
    await Get.putAsync(() => AnalyticsService().init());
    await Get.putAsync(() => CacheService().init());
  }
}

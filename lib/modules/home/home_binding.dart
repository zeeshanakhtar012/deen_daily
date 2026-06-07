import 'package:get/get.dart';
import 'home_controller.dart';
import '../quran/quran_controller.dart';
import '../prayer/prayer_center_controller.dart';
import '../ai_assistant/ai_controller.dart';
import '../../../domain/repositories/quran_repository.dart';
import '../../../data/repositories/quran_repository_impl.dart';
import '../../../domain/repositories/prayer_repository.dart';
import '../../../data/repositories/prayer_repository_impl.dart';
import '../../../services/ai_service.dart';
import '../../../domain/repositories/hadith_repository.dart';
import '../../../data/repositories/hadith_repository_impl.dart';
import '../../../domain/repositories/dua_repository.dart';
import '../../../data/repositories/dua_repository_impl.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<QuranRepository>(() => QuranRepositoryImpl());
    Get.lazyPut<QuranController>(() => QuranController());
    Get.lazyPut<PrayerRepository>(() => PrayerRepositoryImpl());
    Get.lazyPut<PrayerCenterController>(() => PrayerCenterController());
    Get.lazyPut<AIService>(() => AIService());
    Get.lazyPut<AIController>(() => AIController());
    Get.lazyPut<HadithRepository>(() => HadithRepositoryImpl());
    Get.lazyPut<DuaRepository>(() => DuaRepositoryImpl());
  }
}

import 'package:get/get.dart';
import 'app_routes.dart';
import '../modules/splash/splash_screen.dart';
import '../modules/onboarding/onboarding_screen.dart';
import '../modules/auth/views/login_screen.dart';
import '../modules/auth/views/register_screen.dart';
import '../modules/auth/views/forgot_password_screen.dart';
import '../modules/auth/bindings/auth_binding.dart';
import '../modules/home/home_screen.dart';
import '../modules/home/home_binding.dart';
import '../modules/quran/quran_screen.dart';
import '../modules/quran/quran_reader_screen.dart';
import '../modules/quran/quran_binding.dart';
import '../modules/prayer/prayer_center_screen.dart';
import '../modules/prayer/prayer_binding.dart';
import '../modules/ai_assistant/ai_assistant_screen.dart';
import '../modules/ai_assistant/ai_controller.dart';
import '../services/ai_service.dart';
import '../modules/tasbeeh/tasbeeh_screen.dart';
import '../modules/tasbeeh/tasbeeh_controller.dart';
import '../modules/hadith/hadith_screen.dart';
import '../modules/hadith/hadith_controller.dart';
import '../modules/duas/dua_screen.dart';
import '../modules/duas/dua_controller.dart';
import '../modules/zakat/zakat_screen.dart';
import '../modules/zakat/zakat_controller.dart';
import '../modules/mosque_finder/mosque_finder_screen.dart';
import '../modules/mosque_finder/mosque_finder_controller.dart';
import '../modules/goals/goals_screen.dart';
import '../modules/goals/goals_controller.dart';
import '../modules/profile/profile_screen.dart';
import '../modules/profile/profile_controller.dart';

// New module imports
import '../modules/calendar/calendar_screen.dart';
import '../modules/calendar/calendar_controller.dart';
import '../modules/community/community_screen.dart';
import '../modules/community/community_controller.dart';
import '../modules/family/family_screen.dart';
import '../modules/family/family_controller.dart';
import '../modules/hajj_umrah/hajj_screen.dart';
import '../modules/hajj_umrah/hajj_controller.dart';
import '../modules/hifz/hifz_screen.dart';
import '../modules/hifz/hifz_controller.dart';
import '../modules/kids/kids_screen.dart';
import '../modules/kids/kids_controller.dart';
import '../modules/learning/learning_screen.dart';
import '../modules/learning/learning_controller.dart';
import '../modules/qibla/qibla_screen.dart';
import '../modules/qibla/qibla_controller.dart';
import '../modules/ramadan/ramadan_screen.dart';
import '../modules/ramadan/ramadan_controller.dart';
import '../modules/settings/settings_screen.dart';
import '../modules/settings/settings_controller.dart';

class AIAssistantBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AIService());
    Get.lazyPut(() => AIController());
  }
}

class AppPages {
  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(name: Routes.SPLASH, page: () => const SplashScreen()),
    GetPage(name: Routes.ONBOARDING, page: () => const OnboardingScreen()),
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: Routes.REGISTER,
      page: () => const RegisterScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: Routes.FORGOT_PASSWORD,
      page: () => const ForgotPasswordScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: Routes.HOME,
      page: () => const HomeScreen(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.QURAN,
      page: () => const QuranScreen(),
      binding: QuranBinding(),
    ),
    GetPage(
      name: Routes.QURAN_READER,
      page: () => const QuranReaderScreen(),
      binding: QuranBinding(),
    ),
    GetPage(
      name: Routes.PRAYER,
      page: () => const PrayerCenterScreen(),
      binding: PrayerBinding(),
    ),
    GetPage(
      name: Routes.AI_ASSISTANT,
      page: () => const AIAssistantScreen(),
      binding: AIAssistantBinding(),
    ),
    GetPage(
      name: Routes.TASBEEH,
      page: () => const TasbeehScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => TasbeehController())),
    ),
    GetPage(
      name: Routes.HADITH,
      page: () => const HadithScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => HadithController())),
    ),
    GetPage(
      name: Routes.DUAS,
      page: () => const DuaScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => DuaController())),
    ),
    GetPage(
      name: Routes.ZAKAT,
      page: () => const ZakatScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => ZakatController())),
    ),
    GetPage(
      name: Routes.MOSQUE_FINDER,
      page: () => const MosqueFinderScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => MosqueFinderController())),
    ),
    GetPage(
      name: Routes.GOALS,
      page: () => const GoalsScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => GoalsController())),
    ),
    GetPage(
      name: Routes.PROFILE,
      page: () => const ProfileScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => ProfileController())),
    ),
    // --- New Routes ---
    GetPage(
      name: Routes.CALENDAR,
      page: () => const CalendarScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => CalendarController())),
    ),
    GetPage(
      name: Routes.COMMUNITY,
      page: () => const CommunityScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => CommunityController())),
    ),
    GetPage(
      name: Routes.FAMILY,
      page: () => const FamilyScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => FamilyController())),
    ),
    GetPage(
      name: Routes.HAJJ,
      page: () => const HajjScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => HajjController())),
    ),
    GetPage(
      name: Routes.HIFZ,
      page: () => const HifzScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => HifzController())),
    ),
    GetPage(
      name: Routes.KIDS,
      page: () => const KidsScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => KidsController())),
    ),
    GetPage(
      name: Routes.LEARNING,
      page: () => const LearningScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => LearningController())),
    ),
    GetPage(
      name: Routes.QIBLA,
      page: () => const QiblaScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => QiblaController())),
    ),
    GetPage(
      name: Routes.RAMADAN,
      page: () => const RamadanScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => RamadanController())),
    ),
    GetPage(
      name: Routes.SETTINGS,
      page: () => const SettingsScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => SettingsController())),
    ),
  ];
}

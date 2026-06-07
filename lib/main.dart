import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';

import 'firebase_options.dart';
import 'themes/app_theme.dart';
import 'routes/app_routes.dart';
import 'routes/app_pages.dart';
import 'bindings/initial_binding.dart';
import 'data/models/prayer_log_model.dart';
import 'data/models/quran_model.dart';
import 'data/models/ai_chat_model.dart';
import 'data/models/tasbeeh_model.dart';
import 'data/models/hadith_model.dart';
import 'data/models/dua_model.dart';
import 'data/models/zakat_model.dart';
import 'data/models/user_model.dart';
import 'data/models/goal_model.dart';
import 'data/models/achievement_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();
  Hive.registerAdapter(QuranSurahModelAdapter());
  Hive.registerAdapter(QuranAyahModelAdapter());
  Hive.registerAdapter(PrayerLogModelAdapter());
  Hive.registerAdapter(AIChatMessageModelAdapter());
  Hive.registerAdapter(TasbeehSessionModelAdapter());
  Hive.registerAdapter(HadithModelAdapter());
  Hive.registerAdapter(DuaModelAdapter());
  Hive.registerAdapter(ZakatReportModelAdapter());
  Hive.registerAdapter(UserModelAdapter());
  Hive.registerAdapter(GoalModelAdapter());
  Hive.registerAdapter(AchievementModelAdapter());

  await Hive.openBox('settings');
  await Hive.openBox('user_cache');
  await Hive.openBox('prayer_cache');
  await Hive.openBox('quran_cache');
  await Hive.openBox<PrayerLogModel>('prayer_logs');
  await Hive.openBox('qaza_counts');
  await Hive.openBox<QuranSurahModel>('quran_surahs');
  await Hive.openBox<QuranAyahModel>('quran_ayahs');
  await Hive.openBox<AIChatMessageModel>('ai_chats');
  await Hive.openBox<TasbeehSessionModel>('tasbeeh_sessions');
  await Hive.openBox<HadithModel>('hadiths');
  await Hive.openBox<DuaModel>('duas');
  await Hive.openBox<ZakatReportModel>('zakat_reports');
  await Hive.openBox<UserModel>('users');
  await Hive.openBox<GoalModel>('goals');
  await Hive.openBox<AchievementModel>('achievements');
  await Hive.openBox('cache');

  // Initialize Firebase
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  } catch (e) {
    debugPrint("Firebase initialization failed: $e");
  }

  await EasyLocalization.ensureInitialized();

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(
    EasyLocalization(
      supportedLocales: const [
        Locale('en'), Locale('ar'), Locale('ur'),
        Locale('tr'), Locale('id'), Locale('fr'),
      ],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: const DeenDailyApp(),
    ),
  );
}

class DeenDailyApp extends StatelessWidget {
  const DeenDailyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          title: 'Deen Daily',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeMode.system,
          initialBinding: InitialBinding(),
          initialRoute: Routes.SPLASH,
          getPages: AppPages.routes,
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
        );
      },
    );
  }
}

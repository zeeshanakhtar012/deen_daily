import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../models/ai_chat_model.dart';
import '../../models/dua_model.dart';
import '../../models/hadith_model.dart';
import '../../models/prayer_log_model.dart';
import '../../models/quran_model.dart';
import '../../models/tasbeeh_model.dart';
import '../../models/zakat_model.dart';

class HiveManager extends GetxService {
  late Box settings;
  late Box userCache;
  late Box prayerCache;
  late Box<PrayerLogModel> prayerLogs;
  late Box qazaCounts;
  late Box<QuranSurahModel> quranSurahs;
  late Box<QuranAyahModel> quranAyahs;
  late Box<AIChatMessageModel> aiChats;
  late Box<TasbeehSessionModel> tasbeehSessions;
  late Box<HadithModel> hadiths;
  late Box<DuaModel> duas;
  late Box<ZakatReportModel> zakatReports;

  Future<HiveManager> init() async {
    settings = await Hive.openBox('settings');
    userCache = await Hive.openBox('user_cache');
    prayerCache = await Hive.openBox('prayer_cache');
    prayerLogs = await Hive.openBox<PrayerLogModel>('prayer_logs');
    qazaCounts = await Hive.openBox('qaza_counts');
    quranSurahs = await Hive.openBox<QuranSurahModel>('quran_surahs');
    quranAyahs = await Hive.openBox<QuranAyahModel>('quran_ayahs');
    aiChats = await Hive.openBox<AIChatMessageModel>('ai_chats');
    tasbeehSessions = await Hive.openBox<TasbeehSessionModel>('tasbeeh_sessions');
    hadiths = await Hive.openBox<HadithModel>('hadiths');
    duas = await Hive.openBox<DuaModel>('duas');
    zakatReports = await Hive.openBox<ZakatReportModel>('zakat_reports');
    return this;
  }

  T? get<T>(String boxName, String key) {
    return Hive.box(boxName).get(key) as T?;
  }

  Future<void> set<T>(String boxName, String key, T value) async {
    await Hive.box(boxName).put(key, value);
  }

  Future<void> delete(String boxName, String key) async {
    await Hive.box(boxName).delete(key);
  }

  Future<void> clear(String boxName) async {
    await Hive.box(boxName).clear();
  }

  Future<void> clearAll() async {
    await settings.clear();
    await userCache.clear();
    await prayerCache.clear();
    await prayerLogs.clear();
    await qazaCounts.clear();
    await quranSurahs.clear();
    await quranAyahs.clear();
    await aiChats.clear();
    await tasbeehSessions.clear();
    await hadiths.clear();
    await duas.clear();
    await zakatReports.clear();
  }

  Box get settingsBox => settings;
  Box get userCacheBox => userCache;
  Box get prayerCacheBox => prayerCache;
  Box<PrayerLogModel> get prayerLogsBox => prayerLogs;
  Box get qazaCountsBox => qazaCounts;
  Box<QuranSurahModel> get quranSurahsBox => quranSurahs;
  Box<QuranAyahModel> get quranAyahsBox => quranAyahs;
  Box<AIChatMessageModel> get aiChatsBox => aiChats;
  Box<TasbeehSessionModel> get tasbeehSessionsBox => tasbeehSessions;
  Box<HadithModel> get hadithsBox => hadiths;
  Box<DuaModel> get duasBox => duas;
  Box<ZakatReportModel> get zakatReportsBox => zakatReports;
}

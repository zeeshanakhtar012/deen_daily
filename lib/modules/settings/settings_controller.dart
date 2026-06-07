import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

class SettingsController extends GetxController {
  final RxString language = 'en'.obs;
  final RxBool isDarkMode = true.obs;
  final RxString calculationMethod = 'MWL'.obs;
  final RxString madhab = 'Hanafi'.obs;
  final RxString highLatMethod = 'AngleBased'.obs;
  final RxBool notificationsEnabled = true.obs;
  final RxString adhanSound = 'Default'.obs;
  final RxBool dailyAyahNotification = true.obs;
  final RxBool goalReminders = true.obs;
  final RxDouble quranFontSize = 22.0.obs;
  final RxBool translationEnabled = true.obs;

  late Box _settingsBox;

  final Map<String, String> iqamaTimings = {
    'Fajr': '10 min', 'Dhuhr': '10 min', 'Asr': '10 min', 'Maghrib': '5 min', 'Isha': '10 min',
  };

  final List<String> availableLanguages = ['English', 'Arabic', 'Urdu', 'French', 'Turkish', 'Indonesian'];
  final List<String> calculationMethods = ['MWL', 'ISNA', 'Egyptian', 'Umm Al-Qura', 'Karachi', 'Dhabi'];
  final List<String> madhabs = ['Hanafi', 'Shafi\'i', 'Maliki', 'Hanbali'];
  final List<String> highLatMethods = ['AngleBased', 'MiddleOfTheNight', 'SeventhOfTheNight'];
  final List<String> adhanSounds = ['Default', 'Makkah', 'Madinah', 'Al-Aqsa', 'Egyptian'];

  @override
  void onInit() {
    super.onInit();
    _initBox();
  }

  Future<void> _initBox() async {
    _settingsBox = await Hive.openBox('settings');
    loadSettings();
  }

  void loadSettings() {
    language.value = _settingsBox.get('language', defaultValue: 'en');
    isDarkMode.value = _settingsBox.get('isDarkMode', defaultValue: true);
    calculationMethod.value = _settingsBox.get('calculationMethod', defaultValue: 'MWL');
    madhab.value = _settingsBox.get('madhab', defaultValue: 'Hanafi');
    highLatMethod.value = _settingsBox.get('highLatMethod', defaultValue: 'AngleBased');
    notificationsEnabled.value = _settingsBox.get('notificationsEnabled', defaultValue: true);
    adhanSound.value = _settingsBox.get('adhanSound', defaultValue: 'Default');
    dailyAyahNotification.value = _settingsBox.get('dailyAyahNotification', defaultValue: true);
    goalReminders.value = _settingsBox.get('goalReminders', defaultValue: true);
    quranFontSize.value = _settingsBox.get('quranFontSize', defaultValue: 22.0);
    translationEnabled.value = _settingsBox.get('translationEnabled', defaultValue: true);
  }

  Future<void> updateLanguage(String lang) async {
    language.value = lang;
    await _settingsBox.put('language', lang);
    Get.updateLocale(_getLocale(lang));
  }

  Future<void> toggleDarkMode() async {
    isDarkMode.value = !isDarkMode.value;
    await _settingsBox.put('isDarkMode', isDarkMode.value);
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }

  Future<void> updateCalculationMethod(String m) async {
    calculationMethod.value = m;
    await _settingsBox.put('calculationMethod', m);
  }

  Future<void> updateMadhab(String m) async {
    madhab.value = m;
    await _settingsBox.put('madhab', m);
  }

  Future<void> updateHighLatMethod(String m) async {
    highLatMethod.value = m;
    await _settingsBox.put('highLatMethod', m);
  }

  Future<void> toggleNotifications() async {
    notificationsEnabled.value = !notificationsEnabled.value;
    await _settingsBox.put('notificationsEnabled', notificationsEnabled.value);
  }

  Future<void> updateAdhanSound(String sound) async {
    adhanSound.value = sound;
    await _settingsBox.put('adhanSound', sound);
  }

  void previewAdhan() {
    Get.snackbar('Adhan', 'Playing ${adhanSound.value} adhan...', snackPosition: SnackPosition.BOTTOM);
  }

  Future<void> updateIqamaTiming(String prayer, String timing) async {
    iqamaTimings[prayer] = timing;
    await _settingsBox.put('iqama_$prayer', timing);
  }

  Future<void> toggleDailyAyah() async {
    dailyAyahNotification.value = !dailyAyahNotification.value;
    await _settingsBox.put('dailyAyahNotification', dailyAyahNotification.value);
  }

  Future<void> toggleGoalReminders() async {
    goalReminders.value = !goalReminders.value;
    await _settingsBox.put('goalReminders', goalReminders.value);
  }

  Future<void> updateQuranFontSize(double size) async {
    quranFontSize.value = size;
    await _settingsBox.put('quranFontSize', size);
  }

  Future<void> toggleTranslation() async {
    translationEnabled.value = !translationEnabled.value;
    await _settingsBox.put('translationEnabled', translationEnabled.value);
  }

  Future<void> clearCache() async {
    final box = await Hive.openBox('cache');
    await box.clear();
    Get.snackbar('Cache Cleared', 'All cached data has been removed.', snackPosition: SnackPosition.BOTTOM);
  }

  Future<void> exportData() async {
    Get.snackbar('Export', 'Your data is being exported...', snackPosition: SnackPosition.BOTTOM);
  }

  Future<void> deleteAccount() async {
    Get.defaultDialog(
      title: 'Delete Account',
      middleText: 'Are you sure? This action cannot be undone.',
      textConfirm: 'Delete',
      textCancel: 'Cancel',
      confirmTextColor: Colors.white,
      buttonColor: Colors.red,
      onConfirm: () {
        Get.back();
        Get.snackbar('Account Deleted', 'Your account has been deleted.', snackPosition: SnackPosition.BOTTOM);
      },
    );
  }

  Locale _getLocale(String lang) {
    switch (lang) {
      case 'ar': return const Locale('ar');
      case 'ur': return const Locale('ur');
      case 'fr': return const Locale('fr');
      case 'tr': return const Locale('tr');
      case 'id': return const Locale('id');
      default: return const Locale('en');
    }
  }
}

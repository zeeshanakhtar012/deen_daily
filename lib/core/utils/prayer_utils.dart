import 'package:adhan/adhan.dart';
import 'package:flutter/material.dart';
import '../constants/color_constants.dart';

class PrayerUtils {
  static String getPrayerName(String prayer, String locale) {
    switch (prayer.toLowerCase()) {
      case 'fajr':
        return locale == 'ar' ? 'الفجر' : 'Fajr';
      case 'sunrise':
        return locale == 'ar' ? 'الشروق' : 'Sunrise';
      case 'dhuhr':
        return locale == 'ar' ? 'الظهر' : 'Dhuhr';
      case 'asr':
        return locale == 'ar' ? 'العصر' : 'Asr';
      case 'maghrib':
        return locale == 'ar' ? 'المغرب' : 'Maghrib';
      case 'isha':
        return locale == 'ar' ? 'العشاء' : 'Isha';
      default:
        return prayer;
    }
  }

  static String getPrayerArabic(String prayer) {
    switch (prayer.toLowerCase()) {
      case 'fajr':
        return 'الفجر';
      case 'sunrise':
        return 'الشروق';
      case 'dhuhr':
        return 'الظهر';
      case 'asr':
        return 'العصر';
      case 'maghrib':
        return 'المغرب';
      case 'isha':
        return 'العشاء';
      default:
        return prayer;
    }
  }

  static Color getPrayerColor(String prayer) {
    switch (prayer.toLowerCase()) {
      case 'fajr':
        return AppColors.fajrColor;
      case 'dhuhr':
        return AppColors.dhuhrColor;
      case 'asr':
        return AppColors.asrColor;
      case 'maghrib':
        return AppColors.maghribColor;
      case 'isha':
        return AppColors.ishaColor;
      default:
        return AppColors.primary;
    }
  }

  static LinearGradient getPrayerGradient(String prayer) {
    switch (prayer.toLowerCase()) {
      case 'fajr':
        return AppColors.fajrGradient;
      case 'dhuhr':
        return AppColors.dhuhrGradient;
      case 'asr':
        return AppColors.asrGradient;
      case 'maghrib':
        return AppColors.maghribGradient;
      case 'isha':
        return AppColors.ishaGradient;
      default:
        return AppColors.primaryGradient;
    }
  }

  static String getNextPrayer(PrayerTimes times) {
    final now = DateTime.now();
    final prayers = [
      ('Fajr', times.fajr),
      ('Sunrise', times.sunrise),
      ('Dhuhr', times.dhuhr),
      ('Asr', times.asr),
      ('Maghrib', times.maghrib),
      ('Isha', times.isha),
    ];

    String? nextPrayer;
    for (final prayer in prayers) {
      if (prayer.$2.isAfter(now)) {
        nextPrayer = prayer.$1;
        break;
      }
    }

    return nextPrayer ?? 'Fajr';
  }

  static Duration getTimeUntil(String prayerName, PrayerTimes times) {
    final now = DateTime.now();
    DateTime? prayerTime;

    switch (prayerName.toLowerCase()) {
      case 'fajr':
        prayerTime = times.fajr;
        break;
      case 'sunrise':
        prayerTime = times.sunrise;
        break;
      case 'dhuhr':
        prayerTime = times.dhuhr;
        break;
      case 'asr':
        prayerTime = times.asr;
        break;
      case 'maghrib':
        prayerTime = times.maghrib;
        break;
      case 'isha':
        prayerTime = times.isha;
        break;
    }

    if (prayerTime == null) return Duration.zero;
    if (prayerTime.isBefore(now)) return Duration.zero;

    return prayerTime.difference(now);
  }
}

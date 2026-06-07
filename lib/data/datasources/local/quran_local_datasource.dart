import 'package:hive_flutter/hive_flutter.dart';
import '../../models/quran_model.dart';

class QuranLocalDataSource {
  final Box<QuranSurahModel> _surahBox = Hive.box<QuranSurahModel>('quran_surahs');
  final Box<QuranAyahModel> _ayahBox = Hive.box<QuranAyahModel>('quran_ayahs');

  Future<void> cacheSurahs(List<QuranSurahModel> surahs) async {
    await _surahBox.clear();
    for (final surah in surahs) {
      await _surahBox.put(surah.number, surah);
    }
  }

  List<QuranSurahModel>? getCachedSurahs() {
    final surahs = _surahBox.values.toList();
    if (surahs.isEmpty) return null;
    surahs.sort((a, b) => a.number.compareTo(b.number));
    return surahs;
  }

  Future<void> cacheAyahs(int surahNumber, List<QuranAyahModel> ayahs) async {
    final keysToDelete = _ayahBox.keys.where((key) {
      return (key as int) ~/ 1000 == surahNumber;
    }).toList();
    for (final key in keysToDelete) {
      await _ayahBox.delete(key);
    }
    for (final ayah in ayahs) {
      final compositeKey = surahNumber * 1000 + ayah.numberInSurah;
      await _ayahBox.put(compositeKey, ayah);
    }
  }

  List<QuranAyahModel>? getCachedAyahs(int surahNumber) {
    final ayahs = _ayahBox.values.where((ayah) {
      return ayah.numberInSurah <= _ayahBox.values.length;
    }).where((ayah) {
      return _ayahBox.keys.any((key) {
        return (key as int) ~/ 1000 == surahNumber;
      });
    }).toList();
    if (ayahs.isEmpty) return null;
    ayahs.sort((a, b) => a.numberInSurah.compareTo(b.numberInSurah));
    return ayahs;
  }

  Future<void> clearQuranCache() async {
    await _surahBox.clear();
    await _ayahBox.clear();
  }
}

import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/repositories/hadith_repository.dart';
import '../models/hadith_model.dart';

class HadithRepositoryImpl implements HadithRepository {
  final Box<HadithModel> _hadithBox = Hive.box<HadithModel>('hadiths');

  @override
  Future<List<HadithModel>> getDailyHadiths() async {
    final cached = _hadithBox.values.toList();
    if (cached.isNotEmpty) return cached;
    return _fallbackHadiths();
  }

  @override
  Future<List<HadithModel>> getHadithsByBook(String book) async {
    final cached = _hadithBox.values.where((h) => h.book == book).toList();
    if (cached.isNotEmpty) return cached;
    return [];
  }

  List<HadithModel> _fallbackHadiths() {
    final hadiths = [
      HadithModel(
        text: "إِنَّمَا الأَعْمَالُ بِالنِّيَّاتِ",
        translation: "Actions are but by intentions.",
        source: "Sahih Bukhari 1",
        book: "Sahih Bukhari",
        chapter: "Revelation",
      ),
      HadithModel(
        text: "خَيْرُكُمْ مَنْ تَعَلَّمَ الْقُرْآنَ وَعَلَّمَهُ",
        translation:
            "The best among you are those who learn the Quran and teach it.",
        source: "Sahih Bukhari 5027",
        book: "Sahih Bukhari",
        chapter: "Virtues of the Quran",
      ),
    ];
    _cacheHadiths(hadiths);
    return hadiths;
  }

  Future<void> _cacheHadiths(List<HadithModel> hadiths) async {
    for (final hadith in hadiths) {
      final key = "${hadith.book}_${hadith.source}";
      await _hadithBox.put(key, hadith);
    }
  }
}

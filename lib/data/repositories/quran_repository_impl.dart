import 'package:quran/quran.dart' as quran;
import '../../domain/repositories/quran_repository.dart';
import '../models/quran_model.dart';

int _computeAyahId(int surahNumber, int verseNumber) => surahNumber * 1000 + verseNumber;

class QuranRepositoryImpl implements QuranRepository {
  @override
  Future<List<QuranSurahModel>> getSurahList() async {
    List<QuranSurahModel> surahs = [];
    for (int i = 1; i <= 114; i++) {
      surahs.add(QuranSurahModel(
        number: i,
        name: quran.getSurahNameArabic(i),
        englishName: quran.getSurahName(i),
        englishNameTranslation: quran.getSurahNameEnglish(i),
        numberOfAyahs: quran.getVerseCount(i),
        revelationType: quran.getPlaceOfRevelation(i),
      ));
    }
    return surahs;
  }

  @override
  Future<List<QuranAyahModel>> getSurahAyahs(int surahNumber) async {
    List<QuranAyahModel> ayahs = [];
    int verseCount = quran.getVerseCount(surahNumber);
    for (int i = 1; i <= verseCount; i++) {
      ayahs.add(QuranAyahModel(
        number: _computeAyahId(surahNumber, i),
        text: quran.getVerse(surahNumber, i, verseEndSymbol: false),
        numberInSurah: i,
        juz: quran.getJuzNumber(surahNumber, i),
        page: quran.getPageNumber(surahNumber, i),
        translation: quran.getVerseTranslation(surahNumber, i),
      ));
    }
    return ayahs;
  }

  @override
  Future<QuranSurahModel> getSurahDetail(int surahNumber) async {
    return QuranSurahModel(
      number: surahNumber,
      name: quran.getSurahNameArabic(surahNumber),
      englishName: quran.getSurahName(surahNumber),
      englishNameTranslation: quran.getSurahNameEnglish(surahNumber),
      numberOfAyahs: quran.getVerseCount(surahNumber),
      revelationType: quran.getPlaceOfRevelation(surahNumber),
    );
  }
}

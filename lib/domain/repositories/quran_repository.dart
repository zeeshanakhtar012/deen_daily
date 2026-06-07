import '../../data/models/quran_model.dart';

abstract class QuranRepository {
  Future<List<QuranSurahModel>> getSurahList();
  Future<List<QuranAyahModel>> getSurahAyahs(int surahNumber);
  Future<QuranSurahModel> getSurahDetail(int surahNumber);
}

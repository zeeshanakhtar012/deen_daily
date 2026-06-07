import '../../data/models/hadith_model.dart';

abstract class HadithRepository {
  Future<List<HadithModel>> getDailyHadiths();
  Future<List<HadithModel>> getHadithsByBook(String book);
}

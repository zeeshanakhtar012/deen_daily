import '../../data/models/dua_model.dart';

abstract class DuaRepository {
  Future<List<DuaModel>> getDuasByCategory(String category);
  Future<List<String>> getCategories();
}

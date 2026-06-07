import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/repositories/dua_repository.dart';
import '../models/dua_model.dart';

class DuaRepositoryImpl implements DuaRepository {
  final Box<DuaModel> _duaBox = Hive.box<DuaModel>('duas');

  @override
  Future<List<DuaModel>> getDuasByCategory(String category) async {
    final cached = _duaBox.values.where((dua) => dua.category == category).toList();
    if (cached.isNotEmpty) return cached;
    return _fallbackDuas(category);
  }

  @override
  Future<List<String>> getCategories() async {
    final cached = _duaBox.values.map((dua) => dua.category).toSet().toList();
    if (cached.isNotEmpty) return cached;
    return [
      "Morning & Evening",
      "Prayer",
      "Travel",
      "Food & Drink",
      "Happiness & Distress",
      "Protection",
    ];
  }

  List<DuaModel> _fallbackDuas(String category) {
    if (category == "Morning & Evening") {
      final duas = [
        DuaModel(
          title: "Dua for Waking Up",
          arabic:
              "الْحَمْدُ للهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ",
          translation:
              "All praise is for Allah who gave us life after causing us to die, and to Him is the resurrection.",
          transliteration:
              "Alhamdu lillahil-ladhi ahyana ba'da ma amatana wa ilayhin-nushur.",
          category: category,
          source: "Sahih Bukhari",
        ),
      ];
      _cacheDuas(duas);
      return duas;
    }
    return [];
  }

  Future<void> _cacheDuas(List<DuaModel> duas) async {
    for (final dua in duas) {
      final key = "${dua.category}_${dua.title}";
      await _duaBox.put(key, dua);
    }
  }
}

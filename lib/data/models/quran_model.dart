import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'quran_model.g.dart';

@JsonSerializable()
@HiveType(typeId: 1)
class QuranSurahModel extends HiveObject {
  @HiveField(0)
  final int number;
  @HiveField(1)
  final String name;
  @HiveField(2)
  final String englishName;
  @HiveField(3)
  final String englishNameTranslation;
  @HiveField(4)
  final int numberOfAyahs;
  @HiveField(5)
  final String revelationType;

  QuranSurahModel({
    required this.number,
    required this.name,
    required this.englishName,
    required this.englishNameTranslation,
    required this.numberOfAyahs,
    required this.revelationType,
  });

  factory QuranSurahModel.fromJson(Map<String, dynamic> json) => _$QuranSurahModelFromJson(json);
  Map<String, dynamic> toJson() => _$QuranSurahModelToJson(this);
}

@JsonSerializable()
@HiveType(typeId: 2)
class QuranAyahModel extends HiveObject {
  @HiveField(0)
  final int number;
  @HiveField(1)
  final String text;
  @HiveField(2)
  final int numberInSurah;
  @HiveField(3)
  final int juz;
  @HiveField(4)
  final int page;
  @HiveField(5)
  final String translation;

  QuranAyahModel({
    required this.number,
    required this.text,
    required this.numberInSurah,
    required this.juz,
    required this.page,
    required this.translation,
  });

  factory QuranAyahModel.fromJson(Map<String, dynamic> json) => _$QuranAyahModelFromJson(json);
  Map<String, dynamic> toJson() => _$QuranAyahModelToJson(this);
}

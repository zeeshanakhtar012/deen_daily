import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'dua_model.g.dart';

@JsonSerializable()
@HiveType(typeId: 7)
class DuaModel extends HiveObject {
  @HiveField(0)
  final String title;
  @HiveField(1)
  final String arabic;
  @HiveField(2)
  final String translation;
  @HiveField(3)
  final String transliteration;
  @HiveField(4)
  final String category;
  @HiveField(5)
  final String source;

  DuaModel({
    required this.title,
    required this.arabic,
    required this.translation,
    required this.transliteration,
    required this.category,
    required this.source,
  });

  factory DuaModel.fromJson(Map<String, dynamic> json) => _$DuaModelFromJson(json);
  Map<String, dynamic> toJson() => _$DuaModelToJson(this);
}

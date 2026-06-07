import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'hadith_model.g.dart';

@JsonSerializable()
@HiveType(typeId: 6)
class HadithModel extends HiveObject {
  @HiveField(0)
  final String text;
  @HiveField(1)
  final String translation;
  @HiveField(2)
  final String source;
  @HiveField(3)
  final String book;
  @HiveField(4)
  final String chapter;

  HadithModel({
    required this.text,
    required this.translation,
    required this.source,
    required this.book,
    required this.chapter,
  });

  factory HadithModel.fromJson(Map<String, dynamic> json) => _$HadithModelFromJson(json);
  Map<String, dynamic> toJson() => _$HadithModelToJson(this);
}

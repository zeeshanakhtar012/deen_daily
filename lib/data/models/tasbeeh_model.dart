import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'tasbeeh_model.g.dart';

@JsonSerializable()
@HiveType(typeId: 5)
class TasbeehSessionModel extends HiveObject {
  @HiveField(0)
  final String dhikrName;
  @HiveField(1)
  final int count;
  @HiveField(2)
  final int target;
  @HiveField(3)
  final DateTime date;

  TasbeehSessionModel({
    required this.dhikrName,
    required this.count,
    required this.target,
    required this.date,
  });

  factory TasbeehSessionModel.fromJson(Map<String, dynamic> json) => _$TasbeehSessionModelFromJson(json);
  Map<String, dynamic> toJson() => _$TasbeehSessionModelToJson(this);
}

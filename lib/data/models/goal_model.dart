import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'goal_model.g.dart';

@JsonSerializable()
@HiveType(typeId: 21)
class GoalModel extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final String type;
  @HiveField(3)
  final int target;
  @HiveField(4)
  final int progress;
  @HiveField(5)
  final String unit;
  @HiveField(6)
  final String frequency;
  @HiveField(7)
  final DateTime startDate;
  @HiveField(8)
  final DateTime? endDate;
  @HiveField(9)
  final bool isActive;
  @HiveField(10)
  final DateTime createdAt;

  GoalModel({
    required this.id,
    required this.title,
    required this.type,
    required this.target,
    this.progress = 0,
    this.unit = 'times',
    this.frequency = 'daily',
    required this.startDate,
    this.endDate,
    this.isActive = true,
    required this.createdAt,
  });

  factory GoalModel.fromJson(Map<String, dynamic> json) => _$GoalModelFromJson(json);
  Map<String, dynamic> toJson() => _$GoalModelToJson(this);

  GoalModel copyWith({
    String? id,
    String? title,
    String? type,
    int? target,
    int? progress,
    String? unit,
    String? frequency,
    DateTime? startDate,
    DateTime? endDate,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return GoalModel(
      id: id ?? this.id,
      title: title ?? this.title,
      type: type ?? this.type,
      target: target ?? this.target,
      progress: progress ?? this.progress,
      unit: unit ?? this.unit,
      frequency: frequency ?? this.frequency,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

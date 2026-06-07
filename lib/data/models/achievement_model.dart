import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'achievement_model.g.dart';

@JsonSerializable()
@HiveType(typeId: 22)
class AchievementModel extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final String description;
  @HiveField(3)
  final String iconUrl;
  @HiveField(4)
  final String category;
  @HiveField(5)
  final bool isUnlocked;
  @HiveField(6)
  final DateTime? unlockedAt;
  @HiveField(7)
  final double progress;

  AchievementModel({
    required this.id,
    required this.title,
    required this.description,
    this.iconUrl = '',
    required this.category,
    this.isUnlocked = false,
    this.unlockedAt,
    this.progress = 0.0,
  });

  factory AchievementModel.fromJson(Map<String, dynamic> json) =>
      _$AchievementModelFromJson(json);
  Map<String, dynamic> toJson() => _$AchievementModelToJson(this);

  AchievementModel copyWith({
    String? id,
    String? title,
    String? description,
    String? iconUrl,
    String? category,
    bool? isUnlocked,
    DateTime? unlockedAt,
    double? progress,
  }) {
    return AchievementModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      iconUrl: iconUrl ?? this.iconUrl,
      category: category ?? this.category,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      unlockedAt: unlockedAt ?? this.unlockedAt,
      progress: progress ?? this.progress,
    );
  }
}

import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'prayer_log_model.g.dart';

@JsonSerializable()
@HiveType(typeId: 3)
class PrayerLogModel extends HiveObject {
  @HiveField(0)
  final String prayerName;
  @HiveField(1)
  final DateTime date;
  @HiveField(2)
  final bool isCompleted;
  @HiveField(3)
  final bool isQaza;
  @HiveField(4)
  final DateTime? completedAt;

  PrayerLogModel({
    required this.prayerName,
    required this.date,
    this.isCompleted = false,
    this.isQaza = false,
    this.completedAt,
  });

  factory PrayerLogModel.fromJson(Map<String, dynamic> json) => _$PrayerLogModelFromJson(json);
  Map<String, dynamic> toJson() => _$PrayerLogModelToJson(this);

  PrayerLogModel copyWith({
    String? prayerName,
    DateTime? date,
    bool? isCompleted,
    bool? isQaza,
    DateTime? completedAt,
  }) {
    return PrayerLogModel(
      prayerName: prayerName ?? this.prayerName,
      date: date ?? this.date,
      isCompleted: isCompleted ?? this.isCompleted,
      isQaza: isQaza ?? this.isQaza,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}

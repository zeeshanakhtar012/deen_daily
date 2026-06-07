import 'dart:ui' show Color;

class PrayerTimeEntity {
  final String name;
  final DateTime time;
  final Color color;
  final bool isCompleted;
  final bool isQaza;

  const PrayerTimeEntity({
    required this.name,
    required this.time,
    required this.color,
    this.isCompleted = false,
    this.isQaza = false,
  });

  PrayerTimeEntity copyWith({
    String? name,
    DateTime? time,
    Color? color,
    bool? isCompleted,
    bool? isQaza,
  }) {
    return PrayerTimeEntity(
      name: name ?? this.name,
      time: time ?? this.time,
      color: color ?? this.color,
      isCompleted: isCompleted ?? this.isCompleted,
      isQaza: isQaza ?? this.isQaza,
    );
  }
}

class GoalEntity {
  final String id;
  final String title;
  final String description;
  final String type;
  final int targetCount;
  final int currentCount;
  final String period;
  final bool isCompleted;
  final DateTime startDate;
  final DateTime? endDate;
  final DateTime? completedAt;

  const GoalEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.targetCount,
    this.currentCount = 0,
    this.period = 'daily',
    this.isCompleted = false,
    required this.startDate,
    this.endDate,
    this.completedAt,
  });

  GoalEntity copyWith({
    String? id,
    String? title,
    String? description,
    String? type,
    int? targetCount,
    int? currentCount,
    String? period,
    bool? isCompleted,
    DateTime? startDate,
    DateTime? endDate,
    DateTime? completedAt,
  }) {
    return GoalEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      targetCount: targetCount ?? this.targetCount,
      currentCount: currentCount ?? this.currentCount,
      period: period ?? this.period,
      isCompleted: isCompleted ?? this.isCompleted,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}

class AchievementEntity {
  final String id;
  final String title;
  final String description;
  final String icon;
  final String category;
  final int requiredCount;
  final int currentProgress;
  final bool isUnlocked;
  final DateTime? unlockedAt;
  final int xpReward;

  const AchievementEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.category,
    required this.requiredCount,
    this.currentProgress = 0,
    this.isUnlocked = false,
    this.unlockedAt,
    this.xpReward = 0,
  });

  AchievementEntity copyWith({
    String? id,
    String? title,
    String? description,
    String? icon,
    String? category,
    int? requiredCount,
    int? currentProgress,
    bool? isUnlocked,
    DateTime? unlockedAt,
    int? xpReward,
  }) {
    return AchievementEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      category: category ?? this.category,
      requiredCount: requiredCount ?? this.requiredCount,
      currentProgress: currentProgress ?? this.currentProgress,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      unlockedAt: unlockedAt ?? this.unlockedAt,
      xpReward: xpReward ?? this.xpReward,
    );
  }
}

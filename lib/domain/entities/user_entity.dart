class UserEntity {
  final String uid;
  final String email;
  final String displayName;
  final String? photoURL;
  final String gender;
  final String madhab;
  final String calculationMethod;
  final String language;
  final bool isGuest;
  final bool isPremium;
  final DateTime? createdAt;
  final DateTime? lastActiveAt;
  final bool notificationsEnabled;

  const UserEntity({
    required this.uid,
    required this.email,
    required this.displayName,
    this.photoURL,
    this.gender = 'male',
    this.madhab = 'hanafi',
    this.calculationMethod = 'muslim_world_league',
    this.language = 'en',
    this.isGuest = false,
    this.isPremium = false,
    this.createdAt,
    this.lastActiveAt,
    this.notificationsEnabled = true,
  });

  UserEntity copyWith({
    String? uid,
    String? email,
    String? displayName,
    String? photoURL,
    String? gender,
    String? madhab,
    String? calculationMethod,
    String? language,
    bool? isGuest,
    bool? isPremium,
    DateTime? createdAt,
    DateTime? lastActiveAt,
    bool? notificationsEnabled,
  }) {
    return UserEntity(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      photoURL: photoURL ?? this.photoURL,
      gender: gender ?? this.gender,
      madhab: madhab ?? this.madhab,
      calculationMethod: calculationMethod ?? this.calculationMethod,
      language: language ?? this.language,
      isGuest: isGuest ?? this.isGuest,
      isPremium: isPremium ?? this.isPremium,
      createdAt: createdAt ?? this.createdAt,
      lastActiveAt: lastActiveAt ?? this.lastActiveAt,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }
}

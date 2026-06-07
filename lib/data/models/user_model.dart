import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
@HiveType(typeId: 20)
class UserModel extends HiveObject {
  @HiveField(0)
  final String uid;
  @HiveField(1)
  final String email;
  @HiveField(2)
  final String displayName;
  @HiveField(3)
  final String? photoURL;
  @HiveField(4)
  final String gender;
  @HiveField(5)
  final String madhab;
  @HiveField(6)
  final String calculationMethod;
  @HiveField(7)
  final String language;
  @HiveField(8)
  final bool isGuest;
  @HiveField(9)
  final bool isPremium;
  @HiveField(10)
  final DateTime? createdAt;
  @HiveField(11)
  final DateTime? lastActiveAt;
  @HiveField(12)
  final bool notificationsEnabled;

  UserModel({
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

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  UserModel copyWith({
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
    return UserModel(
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

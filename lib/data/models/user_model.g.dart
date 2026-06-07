// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserModelAdapter extends TypeAdapter<UserModel> {
  @override
  final int typeId = 20;

  @override
  UserModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserModel(
      uid: fields[0] as String,
      email: fields[1] as String,
      displayName: fields[2] as String,
      photoURL: fields[3] as String?,
      gender: fields[4] as String,
      madhab: fields[5] as String,
      calculationMethod: fields[6] as String,
      language: fields[7] as String,
      isGuest: fields[8] as bool,
      isPremium: fields[9] as bool,
      createdAt: fields[10] as DateTime?,
      lastActiveAt: fields[11] as DateTime?,
      notificationsEnabled: fields[12] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, UserModel obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.uid)
      ..writeByte(1)
      ..write(obj.email)
      ..writeByte(2)
      ..write(obj.displayName)
      ..writeByte(3)
      ..write(obj.photoURL)
      ..writeByte(4)
      ..write(obj.gender)
      ..writeByte(5)
      ..write(obj.madhab)
      ..writeByte(6)
      ..write(obj.calculationMethod)
      ..writeByte(7)
      ..write(obj.language)
      ..writeByte(8)
      ..write(obj.isGuest)
      ..writeByte(9)
      ..write(obj.isPremium)
      ..writeByte(10)
      ..write(obj.createdAt)
      ..writeByte(11)
      ..write(obj.lastActiveAt)
      ..writeByte(12)
      ..write(obj.notificationsEnabled);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
      uid: json['uid'] as String,
      email: json['email'] as String,
      displayName: json['displayName'] as String,
      photoURL: json['photoURL'] as String?,
      gender: json['gender'] as String? ?? 'male',
      madhab: json['madhab'] as String? ?? 'hanafi',
      calculationMethod:
          json['calculationMethod'] as String? ?? 'muslim_world_league',
      language: json['language'] as String? ?? 'en',
      isGuest: json['isGuest'] as bool? ?? false,
      isPremium: json['isPremium'] as bool? ?? false,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      lastActiveAt: json['lastActiveAt'] == null
          ? null
          : DateTime.parse(json['lastActiveAt'] as String),
      notificationsEnabled: json['notificationsEnabled'] as bool? ?? true,
    );

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
      'uid': instance.uid,
      'email': instance.email,
      'displayName': instance.displayName,
      'photoURL': instance.photoURL,
      'gender': instance.gender,
      'madhab': instance.madhab,
      'calculationMethod': instance.calculationMethod,
      'language': instance.language,
      'isGuest': instance.isGuest,
      'isPremium': instance.isPremium,
      'createdAt': instance.createdAt?.toIso8601String(),
      'lastActiveAt': instance.lastActiveAt?.toIso8601String(),
      'notificationsEnabled': instance.notificationsEnabled,
    };

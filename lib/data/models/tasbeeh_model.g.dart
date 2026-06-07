// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tasbeeh_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TasbeehSessionModelAdapter extends TypeAdapter<TasbeehSessionModel> {
  @override
  final int typeId = 5;

  @override
  TasbeehSessionModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TasbeehSessionModel(
      dhikrName: fields[0] as String,
      count: fields[1] as int,
      target: fields[2] as int,
      date: fields[3] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, TasbeehSessionModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.dhikrName)
      ..writeByte(1)
      ..write(obj.count)
      ..writeByte(2)
      ..write(obj.target)
      ..writeByte(3)
      ..write(obj.date);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TasbeehSessionModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TasbeehSessionModel _$TasbeehSessionModelFromJson(Map<String, dynamic> json) =>
    TasbeehSessionModel(
      dhikrName: json['dhikrName'] as String,
      count: (json['count'] as num).toInt(),
      target: (json['target'] as num).toInt(),
      date: DateTime.parse(json['date'] as String),
    );

Map<String, dynamic> _$TasbeehSessionModelToJson(
        TasbeehSessionModel instance) =>
    <String, dynamic>{
      'dhikrName': instance.dhikrName,
      'count': instance.count,
      'target': instance.target,
      'date': instance.date.toIso8601String(),
    };

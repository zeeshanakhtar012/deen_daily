// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dua_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DuaModelAdapter extends TypeAdapter<DuaModel> {
  @override
  final int typeId = 7;

  @override
  DuaModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DuaModel(
      title: fields[0] as String,
      arabic: fields[1] as String,
      translation: fields[2] as String,
      transliteration: fields[3] as String,
      category: fields[4] as String,
      source: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, DuaModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.title)
      ..writeByte(1)
      ..write(obj.arabic)
      ..writeByte(2)
      ..write(obj.translation)
      ..writeByte(3)
      ..write(obj.transliteration)
      ..writeByte(4)
      ..write(obj.category)
      ..writeByte(5)
      ..write(obj.source);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DuaModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DuaModel _$DuaModelFromJson(Map<String, dynamic> json) => DuaModel(
      title: json['title'] as String,
      arabic: json['arabic'] as String,
      translation: json['translation'] as String,
      transliteration: json['transliteration'] as String,
      category: json['category'] as String,
      source: json['source'] as String,
    );

Map<String, dynamic> _$DuaModelToJson(DuaModel instance) => <String, dynamic>{
      'title': instance.title,
      'arabic': instance.arabic,
      'translation': instance.translation,
      'transliteration': instance.transliteration,
      'category': instance.category,
      'source': instance.source,
    };

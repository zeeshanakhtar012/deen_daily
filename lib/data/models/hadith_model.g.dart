// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hadith_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HadithModelAdapter extends TypeAdapter<HadithModel> {
  @override
  final int typeId = 6;

  @override
  HadithModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HadithModel(
      text: fields[0] as String,
      translation: fields[1] as String,
      source: fields[2] as String,
      book: fields[3] as String,
      chapter: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, HadithModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.text)
      ..writeByte(1)
      ..write(obj.translation)
      ..writeByte(2)
      ..write(obj.source)
      ..writeByte(3)
      ..write(obj.book)
      ..writeByte(4)
      ..write(obj.chapter);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HadithModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HadithModel _$HadithModelFromJson(Map<String, dynamic> json) => HadithModel(
      text: json['text'] as String,
      translation: json['translation'] as String,
      source: json['source'] as String,
      book: json['book'] as String,
      chapter: json['chapter'] as String,
    );

Map<String, dynamic> _$HadithModelToJson(HadithModel instance) =>
    <String, dynamic>{
      'text': instance.text,
      'translation': instance.translation,
      'source': instance.source,
      'book': instance.book,
      'chapter': instance.chapter,
    };

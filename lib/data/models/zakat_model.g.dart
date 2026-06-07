// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'zakat_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ZakatReportModelAdapter extends TypeAdapter<ZakatReportModel> {
  @override
  final int typeId = 8;

  @override
  ZakatReportModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ZakatReportModel(
      year: fields[0] as int,
      cash: fields[1] as double,
      gold: fields[2] as double,
      silver: fields[3] as double,
      business: fields[4] as double,
      investments: fields[5] as double,
      receivables: fields[6] as double,
      liabilities: fields[7] as double,
      netWealth: fields[8] as double,
      zakatAmount: fields[9] as double,
      nisabMet: fields[10] as bool,
      calculatedAt: fields[11] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, ZakatReportModel obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.year)
      ..writeByte(1)
      ..write(obj.cash)
      ..writeByte(2)
      ..write(obj.gold)
      ..writeByte(3)
      ..write(obj.silver)
      ..writeByte(4)
      ..write(obj.business)
      ..writeByte(5)
      ..write(obj.investments)
      ..writeByte(6)
      ..write(obj.receivables)
      ..writeByte(7)
      ..write(obj.liabilities)
      ..writeByte(8)
      ..write(obj.netWealth)
      ..writeByte(9)
      ..write(obj.zakatAmount)
      ..writeByte(10)
      ..write(obj.nisabMet)
      ..writeByte(11)
      ..write(obj.calculatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ZakatReportModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ZakatReportModel _$ZakatReportModelFromJson(Map<String, dynamic> json) =>
    ZakatReportModel(
      year: (json['year'] as num).toInt(),
      cash: (json['cash'] as num?)?.toDouble() ?? 0,
      gold: (json['gold'] as num?)?.toDouble() ?? 0,
      silver: (json['silver'] as num?)?.toDouble() ?? 0,
      business: (json['business'] as num?)?.toDouble() ?? 0,
      investments: (json['investments'] as num?)?.toDouble() ?? 0,
      receivables: (json['receivables'] as num?)?.toDouble() ?? 0,
      liabilities: (json['liabilities'] as num?)?.toDouble() ?? 0,
      netWealth: (json['netWealth'] as num).toDouble(),
      zakatAmount: (json['zakatAmount'] as num).toDouble(),
      nisabMet: json['nisabMet'] as bool,
      calculatedAt: DateTime.parse(json['calculatedAt'] as String),
    );

Map<String, dynamic> _$ZakatReportModelToJson(ZakatReportModel instance) =>
    <String, dynamic>{
      'year': instance.year,
      'cash': instance.cash,
      'gold': instance.gold,
      'silver': instance.silver,
      'business': instance.business,
      'investments': instance.investments,
      'receivables': instance.receivables,
      'liabilities': instance.liabilities,
      'netWealth': instance.netWealth,
      'zakatAmount': instance.zakatAmount,
      'nisabMet': instance.nisabMet,
      'calculatedAt': instance.calculatedAt.toIso8601String(),
    };

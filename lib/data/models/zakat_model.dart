import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'zakat_model.g.dart';

@JsonSerializable()
@HiveType(typeId: 8)
class ZakatReportModel extends HiveObject {
  @HiveField(0)
  final int year;
  @HiveField(1)
  final double cash;
  @HiveField(2)
  final double gold;
  @HiveField(3)
  final double silver;
  @HiveField(4)
  final double business;
  @HiveField(5)
  final double investments;
  @HiveField(6)
  final double receivables;
  @HiveField(7)
  final double liabilities;
  @HiveField(8)
  final double netWealth;
  @HiveField(9)
  final double zakatAmount;
  @HiveField(10)
  final bool nisabMet;
  @HiveField(11)
  final DateTime calculatedAt;

  ZakatReportModel({
    required this.year,
    this.cash = 0,
    this.gold = 0,
    this.silver = 0,
    this.business = 0,
    this.investments = 0,
    this.receivables = 0,
    this.liabilities = 0,
    required this.netWealth,
    required this.zakatAmount,
    required this.nisabMet,
    required this.calculatedAt,
  });

  factory ZakatReportModel.fromJson(Map<String, dynamic> json) => _$ZakatReportModelFromJson(json);
  Map<String, dynamic> toJson() => _$ZakatReportModelToJson(this);
}

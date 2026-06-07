import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ai_chat_model.g.dart';

@JsonSerializable()
@HiveType(typeId: 4)
class AIChatMessageModel extends HiveObject {
  @HiveField(0)
  final String content;
  @HiveField(1)
  final String role; // 'user' or 'model'
  @HiveField(2)
  final DateTime timestamp;

  AIChatMessageModel({
    required this.content,
    required this.role,
    required this.timestamp,
  });

  factory AIChatMessageModel.fromJson(Map<String, dynamic> json) => _$AIChatMessageModelFromJson(json);
  Map<String, dynamic> toJson() => _$AIChatMessageModelToJson(this);
}

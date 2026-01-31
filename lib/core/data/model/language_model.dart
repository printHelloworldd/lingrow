// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

import 'package:lingrow/core/domain/entity/language_entity.dart';
import 'package:lingrow/core/domain/entity/language_level.dart';

part 'language_model.g.dart';

@JsonSerializable(explicitToJson: true)
class LanguageModel {
  final String name;
  @JsonKey(fromJson: _levelFromJson, toJson: _levelToJson)
  final LanguageLevel level;

  LanguageModel({required this.name, required this.level});

  factory LanguageModel.fromJson(Map<String, dynamic> json) =>
      _$LanguageModelFromJson(json);

  Map<String, dynamic> toJson() => _$LanguageModelToJson(this);

  // Конвертер между String и Enum
  static LanguageLevel _levelFromJson(String value) =>
      LanguageLevel.values.firstWhere((e) => e.label == value);

  static String _levelToJson(LanguageLevel level) => level.label;

  // Конвертация между Model ↔ Entity
  LanguageEntity toEntity() => LanguageEntity(name: name, level: level);
  factory LanguageModel.fromEntity(LanguageEntity entity) =>
      LanguageModel(name: entity.name, level: entity.level);
}

import 'package:json_annotation/json_annotation.dart';
import 'package:lingrow/core/domain/entity/language_dto_entity.dart';

part 'language_dto_model.g.dart';

@JsonSerializable(explicitToJson: true)
class LanguageDtoModel {
  final String code;
  final String name;

  LanguageDtoModel({required this.name, required this.code});

  factory LanguageDtoModel.fromJson(Map<String, dynamic> json) =>
      _$LanguageDtoModelFromJson(json);

  Map<String, dynamic> toJson() => _$LanguageDtoModelToJson(this);

  // Конвертация между Model ↔ Entity
  LanguageDtoEntity toEntity() => LanguageDtoEntity(name: name, code: code);
  factory LanguageDtoModel.fromEntity(LanguageDtoEntity entity) =>
      LanguageDtoModel(name: entity.name, code: entity.code);
}

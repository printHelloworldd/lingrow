import 'package:lingrow/core/data/model/language_model.dart';
import 'package:lingrow/feature/Card/data/model/card_model.dart';
import 'package:lingrow/feature/Card/domain/entity/card_entity.dart';

extension CardMapper on CardModel {
  CardEntity toEntity() => CardEntity(
    id: id,
    content: content,
    translation: translation,
    createdAt: createdAt,
    repeatedAt: repeatedAt,
    example: example,
    language: language.toEntity(),
    repCount: repCount,
  );
}

extension CardEntityMapper on CardEntity {
  CardModel toModel() => CardModel(
    id: id,
    content: content,
    translation: translation,
    createdAt: createdAt,
    repeatedAt: repeatedAt,
    example: example,
    language: LanguageModel.fromEntity(language),
    repCount: repCount,
  );
}

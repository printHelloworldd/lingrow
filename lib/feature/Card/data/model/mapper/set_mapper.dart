import 'package:lingrow/feature/Card/data/model/set_model.dart';
import 'package:lingrow/feature/Card/domain/entity/set_entity.dart';

extension SetMapper on SetModel {
  SetEntity toEntity() =>
      SetEntity(id: id, name: name, cards: cards, language: language);
}

extension SetEntityMapper on SetEntity {
  SetModel toModel() =>
      SetModel(id: id, name: name, cards: cards, language: language);
}

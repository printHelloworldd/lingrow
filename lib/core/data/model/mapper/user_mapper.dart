import 'package:lingrow/core/data/model/language_model.dart';
import 'package:lingrow/core/data/model/user_model.dart';
import 'package:lingrow/core/domain/entity/user_entity.dart';

extension UserMapper on UserModel {
  UserEntity toEntity() => UserEntity(
    id: id,
    email: email,
    languages: languages.map((l) => l.toEntity()).toList(),
  );
}

extension UserEntityMapper on UserEntity {
  UserModel toModel() => UserModel(
    id: id,
    email: email,
    languages: languages.map((l) => LanguageModel.fromEntity(l)).toList(),
  );
}

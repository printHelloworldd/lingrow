// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:collection/collection.dart';
import 'package:equatable/equatable.dart';

import 'package:lingrow/core/domain/entity/language_entity.dart';

const _listStrEq = ListEquality<LanguageEntity>();

class UserEntity extends Equatable {
  final String id;
  // final String username;
  final String email;
  final List<LanguageEntity> languages;

  const UserEntity({
    required this.id,
    // required this.username,
    required this.email,
    required this.languages,
  });

  @override
  List<Object?> get props => [id, email, _listStrEq.hash(languages)];

  UserEntity copyWith({
    String? id,
    String? email,
    List<LanguageEntity>? languages,
  }) {
    return UserEntity(
      id: id ?? this.id,
      email: email ?? this.email,
      languages: languages ?? this.languages,
    );
  }
}

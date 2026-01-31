// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

import 'package:lingrow/core/domain/entity/language_level.dart';

class LanguageEntity extends Equatable {
  final String name;
  final LanguageLevel level;

  const LanguageEntity({required this.name, required this.level});

  @override
  List<Object?> get props => [name, level];

  LanguageEntity copyWith({String? name, LanguageLevel? level}) {
    return LanguageEntity(name: name ?? this.name, level: level ?? this.level);
  }
}

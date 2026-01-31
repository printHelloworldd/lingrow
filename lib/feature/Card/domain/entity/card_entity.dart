// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:lingrow/core/domain/entity/language_entity.dart';

class CardEntity extends Equatable {
  final String? id;
  final String content;
  final String translation;
  final LanguageEntity language;
  final String? example;
  final DateTime createdAt;
  final DateTime? repeatedAt;
  final int? repCount;

  const CardEntity({
    this.id,
    required this.content,
    required this.translation,
    required this.language,
    this.example,
    required this.createdAt,
    this.repeatedAt,
    this.repCount,
  });

  set repCount(int value) {
    repCount = value;
  }

  @override
  List<Object?> get props => [
    id,
    content,
    translation,
    example,
    createdAt,
    repeatedAt,
  ];

  CardEntity copyWith({
    String? id,
    String? content,
    String? translation,
    String? example,
    DateTime? createdAt,
    DateTime? repeatedAt,
    int? repCount,
    LanguageEntity? language,
  }) {
    return CardEntity(
      id: id ?? this.id,
      content: content ?? this.content,
      translation: translation ?? this.translation,
      example: example ?? this.example,
      createdAt: createdAt ?? this.createdAt,
      repeatedAt: repeatedAt ?? this.repeatedAt,
      repCount: repCount ?? this.repCount,
      language: language ?? this.language,
    );
  }
}

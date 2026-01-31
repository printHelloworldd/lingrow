// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

import 'package:lingrow/config/json_serializable/timestamp_converter.dart';
import 'package:lingrow/core/data/model/language_model.dart';

part 'card_model.g.dart';

@JsonSerializable(explicitToJson: true)
class CardModel {
  final String? id;
  final String content;
  final String translation;
  final String? example;
  final LanguageModel language;
  @TimestampConverter()
  final DateTime createdAt;
  @TimestampConverter()
  final DateTime? repeatedAt;
  final int? repCount;

  CardModel({
    this.id,
    required this.content,
    required this.translation,
    required this.language,
    this.example,
    required this.createdAt,
    this.repeatedAt,
    this.repCount,
  });

  factory CardModel.fromJson(Map<String, dynamic> json) =>
      _$CardModelFromJson(json);

  Map<String, dynamic> toJson() => _$CardModelToJson(this);
}

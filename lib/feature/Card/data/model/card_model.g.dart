// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CardModel _$CardModelFromJson(Map<String, dynamic> json) => CardModel(
  id: json['id'] as String?,
  content: json['content'] as String,
  translation: json['translation'] as String,
  language: LanguageModel.fromJson(json['language'] as Map<String, dynamic>),
  example: json['example'] as String?,
  createdAt: const TimestampConverter().fromJson(json['createdAt'] as String),
  repeatedAt: _$JsonConverterFromJson<String, DateTime>(
    json['repeatedAt'],
    const TimestampConverter().fromJson,
  ),
  repCount: (json['repCount'] as num?)?.toInt(),
);

Map<String, dynamic> _$CardModelToJson(CardModel instance) => <String, dynamic>{
  'id': instance.id,
  'content': instance.content,
  'translation': instance.translation,
  'example': instance.example,
  'language': instance.language.toJson(),
  'createdAt': const TimestampConverter().toJson(instance.createdAt),
  'repeatedAt': _$JsonConverterToJson<String, DateTime>(
    instance.repeatedAt,
    const TimestampConverter().toJson,
  ),
  'repCount': instance.repCount,
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);

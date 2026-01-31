// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'set_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SetModel _$SetModelFromJson(Map<String, dynamic> json) => SetModel(
  id: json['id'] as String?,
  name: json['name'] as String,
  language: json['language'] as String,
  cards: (json['cards'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$SetModelToJson(SetModel instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'language': instance.language,
  'cards': instance.cards,
};

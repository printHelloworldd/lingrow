// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'text_generation_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TextGenerationDto _$TextGenerationDtoFromJson(Map<String, dynamic> json) =>
    TextGenerationDto(
      language: json['language'] as String,
      languageLvl: json['languageLvl'] as String,
      words: (json['words'] as List<dynamic>).map((e) => e as String).toList(),
      appUserId: json['appUserId'] as String,
    );

Map<String, dynamic> _$TextGenerationDtoToJson(TextGenerationDto instance) =>
    <String, dynamic>{
      'language': instance.language,
      'languageLvl': instance.languageLvl,
      'words': instance.words,
      'appUserId': instance.appUserId,
    };

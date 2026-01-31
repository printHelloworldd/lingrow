import 'package:json_annotation/json_annotation.dart';

part 'text_generation_dto.g.dart';

@JsonSerializable()
class TextGenerationDto {
  final String language;
  final String languageLvl;
  final List<String> words;
  final String appUserId;

  TextGenerationDto({
    required this.language,
    required this.languageLvl,
    required this.words,
    required this.appUserId,
  });

  factory TextGenerationDto.fromJson(Map<String, dynamic> json) =>
      _$TextGenerationDtoFromJson(json);
  Map<String, dynamic> toJson() => _$TextGenerationDtoToJson(this);
}

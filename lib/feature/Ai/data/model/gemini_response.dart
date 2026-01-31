import 'package:json_annotation/json_annotation.dart';
import 'package:lingrow/feature/Ai/data/model/candidate.dart';

part 'gemini_response.g.dart';

@JsonSerializable()
class GeminiResponse {
  final List<Candidate> candidates;

  GeminiResponse({required this.candidates});

  factory GeminiResponse.fromJson(Map<String, dynamic> json) =>
      _$GeminiResponseFromJson(json);
  Map<String, dynamic> toJson() => _$GeminiResponseToJson(this);
}

import 'package:json_annotation/json_annotation.dart';
import 'package:lingrow/feature/Ai/data/model/content.dart';

part 'candidate.g.dart';

@JsonSerializable()
class Candidate {
  final Content content;

  Candidate({required this.content});

  factory Candidate.fromJson(Map<String, dynamic> json) =>
      _$CandidateFromJson(json);
  Map<String, dynamic> toJson() => _$CandidateToJson(this);
}

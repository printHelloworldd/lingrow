import 'package:json_annotation/json_annotation.dart';
import 'package:lingrow/feature/Ai/data/model/part.dart';

part 'content.g.dart';

@JsonSerializable()
class Content {
  final List<Part> parts;

  Content({required this.parts});

  factory Content.fromJson(Map<String, dynamic> json) =>
      _$ContentFromJson(json);
  Map<String, dynamic> toJson() => _$ContentToJson(this);
}

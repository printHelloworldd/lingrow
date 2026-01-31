// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'set_model.g.dart';

@JsonSerializable()
class SetModel {
  final String? id;
  final String name;
  final String language;
  final List<String> cards;

  SetModel({
    this.id,
    required this.name,
    required this.language,
    required this.cards,
  });

  factory SetModel.fromJson(Map<String, dynamic> json) =>
      _$SetModelFromJson(json);

  Map<String, dynamic> toJson() => _$SetModelToJson(this);
}

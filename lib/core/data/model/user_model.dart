import 'package:json_annotation/json_annotation.dart';
import 'package:lingrow/core/data/model/language_model.dart';

part 'user_model.g.dart';

@JsonSerializable(explicitToJson: true)
class UserModel {
  final String id;
  // final String username;
  final String email;
  final List<LanguageModel> languages;

  UserModel({required this.id, required this.email, required this.languages});

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}

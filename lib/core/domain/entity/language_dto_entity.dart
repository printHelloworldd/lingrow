import 'package:equatable/equatable.dart';

class LanguageDtoEntity extends Equatable {
  final String code;
  final String name;

  const LanguageDtoEntity({required this.code, required this.name});

  @override
  List<Object?> get props => [code, name];
}

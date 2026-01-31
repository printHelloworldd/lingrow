// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:collection/collection.dart';
import 'package:equatable/equatable.dart';

const _listStrEq = ListEquality<String>();

class SetEntity extends Equatable {
  final String? id;
  final String name;
  final String language;
  final List<String> cards;

  const SetEntity({
    this.id,
    required this.name,
    required this.cards,
    required this.language,
  });

  @override
  List<Object?> get props => [id, name, _listStrEq.hash(cards)];

  SetEntity copyWith({
    String? id,
    String? name,
    String? language,
    List<String>? cards,
  }) {
    return SetEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      language: language ?? this.language,
      cards: cards ?? this.cards,
    );
  }
}

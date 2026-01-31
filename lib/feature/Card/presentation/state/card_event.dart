// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'card_bloc.dart';

sealed class CardEvent extends Equatable {
  const CardEvent();

  @override
  List<Object> get props => [];
}

class SaveCard extends CardEvent {
  final String? cardId;
  final String content;
  final String translation;
  final String? example;
  final LanguageEntity language;
  final List<CardEntity> cards;

  const SaveCard({
    this.cardId,
    required this.content,
    required this.translation,
    required this.example,
    required this.language,
    required this.cards,
  });
}

class UpdateCard extends CardEvent {
  final CardEntity card;
  final List<CardEntity> cards;

  const UpdateCard({required this.card, required this.cards});
}

class DeleteCard extends CardEvent {
  final String cardId;
  final List<CardEntity> cards;

  const DeleteCard({required this.cardId, required this.cards});
}

class SaveSet extends CardEvent {
  final String setName;
  final String language;
  final List<String> cards;

  const SaveSet({
    required this.setName,
    required this.language,
    required this.cards,
  });
}

class DeleteSet extends CardEvent {
  final String cardId;

  const DeleteSet({required this.cardId});
}

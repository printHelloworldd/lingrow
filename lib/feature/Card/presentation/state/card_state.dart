part of 'card_bloc.dart';

sealed class CardState extends Equatable {
  const CardState();

  @override
  List<Object> get props => [];
}

final class CardInitial extends CardState {}

final class CardSaved extends CardState {}

final class CardSavingFailure extends CardState {
  final Object? exception;

  const CardSavingFailure(this.exception);
}

final class CardDeleted extends CardState {}

final class CardDeletionFailure extends CardState {
  final Object? exception;

  const CardDeletionFailure({required this.exception});
}

final class CardsListUpdated extends CardState {
  final List<CardEntity> cards;

  const CardsListUpdated({required this.cards});

  @override
  List<Object> get props => [cards];
}

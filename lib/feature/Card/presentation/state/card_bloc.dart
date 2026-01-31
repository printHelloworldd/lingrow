// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/entity/language_entity.dart';
import 'package:lingrow/core/utils/rep_calc.dart';
import 'package:lingrow/feature/Card/domain/entity/card_entity.dart';
import 'package:lingrow/feature/Card/domain/usecase/delete_card_uc.dart';
import 'package:lingrow/feature/Card/domain/usecase/delete_set_uc.dart';
import 'package:lingrow/feature/Card/domain/usecase/save_card_uc.dart';
import 'package:lingrow/feature/Card/domain/usecase/save_set_uc.dart';
import 'package:lingrow/feature/Card/domain/usecase/update_card_uc.dart';

part 'card_event.dart';
part 'card_state.dart';

class CardBloc extends Bloc<CardEvent, CardState> {
  final SaveCardUc saveCard;
  final DeleteCardUc deleteCard;
  final UpdateCardUc updateCard;
  final SaveSetUc saveSet;
  final DeleteSetUc deleteSet;

  List<CardEntity>? _cachedCards;
  // List<CardEntity>? _learningCards;

  List<CardEntity>? get cards => _cachedCards;
  // List<CardEntity>? get learningCards => _learningCards;

  // void _setLearningCards(String lang) {
  //   _learningCards = RepCalc.getCardsToRepeat(_cachedCards?.where((card) => card.language.name == lang)
  //       .toList()?? [])["studyCards"];
  // }

  CardBloc(
    this.saveCard,
    this.deleteCard,
    this.updateCard,
    this.saveSet,
    this.deleteSet,
  ) : super(CardInitial()) {
    on<SaveCard>((event, emit) async {
      final result = await saveCard(
        cardId: event.cardId,
        content: event.content,
        translation: event.translation,
        example: event.example,
        language: event.language,
      );

      result.fold(
        (failure) {
          if (kDebugMode) {
            print("Failed to save card: ${failure.message}");
          }

          if (failure is EmptyCardFailure) {
            emit(CardSavingFailure(failure.message));
          } else {
            emit(
              CardSavingFailure("Couldn't save the card. Something went wrong"),
            );
          }
        },
        (newCard) {
          final List<CardEntity> cards = event.cards
              .map((card) => card.id == newCard.id ? newCard : card)
              .toList();
          cards.add(newCard);

          _cachedCards = cards;

          emit(CardsListUpdated(cards: cards));
        },
      );
    });

    on<DeleteCard>((event, emit) async {
      final result = await deleteCard(event.cardId);

      result.fold(
        (failure) {
          emit(CardDeletionFailure(exception: "Couldn't delete the card"));
        },
        (_) {
          final List<CardEntity> cards = event.cards
              .where((card) => card.id != event.cardId)
              .toList();

          _cachedCards = cards;

          emit(CardsListUpdated(cards: cards));
        },
      );
    });

    on<UpdateCard>((event, emit) async {
      final result = await updateCard(event.card);

      result.fold(
        (failure) {
          if (kDebugMode) {
            print("Couldn't update the card");
          }

          CardSavingFailure("Couldn't update the card. Something went wrong");
        },
        (updatedCard) {
          final List<CardEntity> cards = event.cards
              .map((card) => card.id == updatedCard.id ? updatedCard : card)
              .toList();

          _cachedCards = cards;

          emit(CardsListUpdated(cards: cards));
        },
      );
    });

    on<SaveSet>((event, emit) async {
      final result = await saveSet(
        setName: event.setName,
        language: event.language,
        cards: event.cards,
      );

      result.fold((failure) {
        if (kDebugMode) {
          print("Couldn't save the set");
        }
      }, (_) {});
    });

    on<DeleteSet>((event, emit) async {
      final result = await deleteSet(event.cardId);

      result.fold((failure) {
        if (kDebugMode) {
          print("Couldn't delete the set");
        }
      }, (_) {});
    });

    // on<GetSets>((event, emit) async {
    //   final result = await getAllSets();

    //   result.fold((failure) {
    //     if (kDebugMode) {
    //       print("Couldn't get sets");
    //     }
    //   }, (_) {});
    // });
  }

  // CardBloc copyWith({SaveCardUc? saveCard}) {
  //   return CardBloc(saveCard ?? this.saveCard);
  // }

  // Map<String, dynamic> toMap() {
  //   return <String, dynamic>{'saveCard': saveCard.toMap()};
  // }

  // factory CardBloc.fromMap(Map<String, dynamic> map) {
  //   return CardBloc(
  //     SaveCardUc.fromMap(map['saveCard'] as Map<String, dynamic>),
  //   );
  // }

  // String toJson() => json.encode(toMap());

  // factory CardBloc.fromJson(String source) =>
  //     CardBloc.fromMap(json.decode(source) as Map<String, dynamic>);

  // @override
  // String toString() => 'CardBloc(saveCard: $saveCard)';

  // @override
  // bool operator ==(covariant CardBloc other) {
  //   if (identical(this, other)) return true;

  //   return other.saveCard == saveCard;
  // }

  // @override
  // int get hashCode => saveCard.hashCode;
}

import 'dart:math';

import 'package:dartz/dartz.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/entity/language_entity.dart';
import 'package:lingrow/feature/Ai/domain/repository/text_generator_repository.dart';
import 'package:lingrow/feature/Card/domain/entity/card_entity.dart';

class GenerateTextUc {
  final TextGeneratorRepository textGeneratorRepository;

  GenerateTextUc({required this.textGeneratorRepository});

  Future<Either<Failure, String>> call({
    required LanguageEntity language,
    required List<CardEntity>? allCards,
  }) async {
    final List<String> archivedWords = [];
    final List<String> learntWords = [];
    final List<String> newWords = [];

    if (allCards != null && allCards.isNotEmpty) {
      for (var card in allCards) {
        if (card.repeatedAt != null) {
          if (card.repeatedAt!.compareTo(DateTime.now()) > 7) {
            archivedWords.add(card.content);
          } else if (card.repeatedAt!.compareTo(DateTime.now()) <= 7) {
            learntWords.add(card.content);
          } else if (card.repeatedAt!.compareTo(DateTime.now()) <= 3) {
            newWords.add(card.content);
          }
        }
      }

      archivedWords.shuffle();
      learntWords.shuffle();
      newWords.shuffle();
    }

    final List<String> words = [
      ...archivedWords.sublist(0, takePercent(archivedWords, 0.1)),
      ...learntWords.sublist(0, takePercent(learntWords, 0.3)),
      ...newWords.sublist(0, takePercent(newWords, 0.6)),
    ];

    return await textGeneratorRepository.generateContent(
      language: language.name,
      lvl: language.level.name,
      words: words,
    );
  }

  int takePercent(List list, double percent) {
    if (list.isEmpty) return 0;
    return max(1, (list.length * percent).floor());
  }
}

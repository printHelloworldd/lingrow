// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';

import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/entity/language_entity.dart';
import 'package:lingrow/core/domain/repository/firestore_repository.dart';
import 'package:lingrow/feature/Auth/domain/repository/auth_repository.dart';
import 'package:lingrow/feature/Card/domain/entity/card_entity.dart';

class SaveCardUc {
  final FirestoreRepository firestoreRepository;
  final AuthRepository authRepository;

  SaveCardUc({required this.firestoreRepository, required this.authRepository});

  Future<Either<Failure, CardEntity>> call({
    final String? cardId,
    required final String content,
    required final String translation,
    final String? example,
    required final LanguageEntity language,
  }) async {
    final String? userId = authRepository.getCurrentUserID();
    if (userId == null) {
      return Left(CommonFailure("Current user ID is null"));
    }

    if (content.isEmpty || translation.isEmpty) {
      return Left(
        EmptyCardFailure("Card content and translation are required"),
      );
    }

    final today = DateTime.now();
    final CardEntity card = CardEntity(
      id: cardId,
      content: content,
      translation: translation,
      createdAt: today,
      example: example,
      language: language,
    );

    return await firestoreRepository.saveCard(userId: userId, card: card);
  }
}

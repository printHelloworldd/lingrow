// ignore_for_file: public_member_api_docs, sort_constructors_first
// Updates card after repetition
import 'package:dartz/dartz.dart';

import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/repository/firestore_repository.dart';
import 'package:lingrow/core/utils/rep_calc.dart';
import 'package:lingrow/feature/Auth/domain/repository/auth_repository.dart';
import 'package:lingrow/feature/Card/domain/entity/card_entity.dart';

class UpdateCardUc {
  final FirestoreRepository firestoreRepository;
  final AuthRepository authRepository;

  UpdateCardUc({
    required this.firestoreRepository,
    required this.authRepository,
  });

  Future<Either<Failure, CardEntity>> call(CardEntity card) async {
    final String? userId = authRepository.getCurrentUserID();
    if (userId == null || userId.isEmpty) {
      return Left(CommonFailure("User id is null"));
    }

    final DateTime today = DateTime.now();

    int repCount = (card.repCount ?? 0) + 1;
    // Set method
    // card.repCount = repCount;

    if (card.repeatedAt != null) {
      if (today.isAfter(
        card.repeatedAt!.add(Duration(days: RepCalc.getY(repCount))),
      )) {
        repCount = RepCalc.resetRepCount(repCount, card.repeatedAt!);
      }
    }

    return await firestoreRepository.saveCard(
      userId: userId,
      // CopyWith method
      card: card.copyWith(repeatedAt: today, repCount: repCount),
    );
  }
}

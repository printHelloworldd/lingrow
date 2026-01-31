// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';

import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/repository/firestore_repository.dart';
import 'package:lingrow/feature/Auth/domain/repository/auth_repository.dart';

class DeleteCardUc {
  final FirestoreRepository firestoreRepository;
  final AuthRepository authRepository;

  DeleteCardUc({
    required this.firestoreRepository,
    required this.authRepository,
  });

  Future<Either<Failure, Unit>> call(String cardId) async {
    final String? userId = authRepository.getCurrentUserID();

    if (userId == null) {
      return Left(CommonFailure("User ID is null"));
    }

    return await firestoreRepository.deleteCard(userId: userId, cardId: cardId);
  }
}

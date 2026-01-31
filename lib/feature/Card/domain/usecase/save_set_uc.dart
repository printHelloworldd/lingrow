// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';

import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/repository/firestore_repository.dart';
import 'package:lingrow/feature/Auth/domain/repository/auth_repository.dart';
import 'package:lingrow/feature/Card/domain/entity/set_entity.dart';

class SaveSetUc {
  final FirestoreRepository firestoreRepository;
  final AuthRepository authRepository;

  SaveSetUc({required this.firestoreRepository, required this.authRepository});

  Future<Either<Failure, Unit>> call({
    required String setName,
    required String language,
    required List<String> cards,
  }) async {
    final String? userId = authRepository.getCurrentUserID();
    if (userId == null) {
      return Left(CommonFailure("Current user id is null"));
    }

    final SetEntity setEntity = SetEntity(
      name: setName,
      cards: cards,
      language: language,
    );

    return await firestoreRepository.saveSet(userId: userId, set: setEntity);
  }
}

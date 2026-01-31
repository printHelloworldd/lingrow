import 'package:dartz/dartz.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/repository/firestore_repository.dart';
import 'package:lingrow/feature/Card/domain/entity/card_entity.dart';

class GetAllCardsUc {
  final FirestoreRepository firestoreRepository;

  GetAllCardsUc({required this.firestoreRepository});

  Future<Either<Failure, List<CardEntity>>> call(String userId) async {
    return await firestoreRepository.getCards(userId);
  }
}

import 'package:dartz/dartz.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/entity/user_entity.dart';
import 'package:lingrow/feature/Card/domain/entity/card_entity.dart';
import 'package:lingrow/feature/Card/domain/entity/set_entity.dart';

abstract class FirestoreRepository {
  Future<Either<Failure, Unit>> saveUser({
    required UserEntity user,
    required String fcmToken,
  });

  Future<Either<Failure, bool>> isUserCreated(String userID);

  Future<Either<Failure, UserEntity>> getUserData(String userID);

  Future<Either<Failure, Unit>> saveToken(String userId, String newToken);

  Future<Either<Failure, String?>> getToken(String userId);

  Future<Either<Failure, CardEntity>> saveCard({
    required String userId,
    required CardEntity card,
  });

  Future<Either<Failure, Unit>> deleteCard({
    required String userId,
    required String cardId,
  });

  Future<Either<Failure, List<CardEntity>>> getCards(String userId);

  Future<Either<Failure, Unit>> saveSet({
    required String userId,
    required SetEntity set,
  });

  Future<Either<Failure, Unit>> deleteSet({
    required String userId,
    required String setId,
  });

  Future<Either<Failure, List<SetEntity>>> getSets(String userId);
}

import 'package:dartz/dartz.dart';
import 'package:lingrow/core/data/datasource/firestore_datasource.dart';
import 'package:lingrow/core/data/model/mapper/user_mapper.dart';
import 'package:lingrow/core/data/model/user_model.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/entity/user_entity.dart';
import 'package:lingrow/core/domain/repository/firestore_repository.dart';
import 'package:lingrow/feature/Card/data/model/card_model.dart';
import 'package:lingrow/feature/Card/data/model/mapper/card_mapper.dart';
import 'package:lingrow/feature/Card/data/model/mapper/set_mapper.dart';
import 'package:lingrow/feature/Card/data/model/set_model.dart';
import 'package:lingrow/feature/Card/domain/entity/card_entity.dart';
import 'package:lingrow/feature/Card/domain/entity/set_entity.dart';

class FirestoreRepositoryImpl implements FirestoreRepository {
  final FirestoreDatasource firestoreDatasource;

  FirestoreRepositoryImpl({required this.firestoreDatasource});

  @override
  Future<Either<Failure, String?>> getToken(String userId) async {
    try {
      return Right(await firestoreDatasource.getToken(userId));
    } on Exception catch (e) {
      return Left(CommonFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> getUserData(String userID) async {
    try {
      final Map<String, dynamic>? rawData = await firestoreDatasource
          .getUserData(userID);

      if (rawData == null) {
        return Left(
          CommonFailure("Failed to get user data. user data is null"),
        );
      }

      return Right(UserModel.fromJson(rawData).toEntity());
    } on Exception catch (e) {
      return Left(CommonFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> isUserCreated(String userID) async {
    try {
      return Right(await firestoreDatasource.isUserCreated(userID));
    } on Exception catch (e) {
      return Left(CommonFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveToken(
    String userId,
    String newToken,
  ) async {
    try {
      await firestoreDatasource.saveToken(userId, newToken);

      return Right(unit);
    } on Exception catch (e) {
      return Left(CommonFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveUser({
    required UserEntity user,
    required String fcmToken,
  }) async {
    try {
      await firestoreDatasource.saveUser(
        userData: {...user.toModel().toJson(), "fcmToken": fcmToken},
        userID: user.id,
      );

      return Right(unit);
    } on Exception catch (e) {
      return Left(CommonFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteCard({
    required String userId,
    required String cardId,
  }) async {
    try {
      await firestoreDatasource.deleteCard(userId: userId, cardId: cardId);

      return Right(unit);
    } on Exception catch (e) {
      return Left(CommonFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CardEntity>>> getCards(String userId) async {
    try {
      final List<Map<String, dynamic>> rawCards = await firestoreDatasource
          .getCards(userId);

      return Right(
        rawCards
            .map((rawCard) => CardModel.fromJson(rawCard).toEntity())
            .toList(),
      );
    } on Exception catch (e) {
      return Left(CommonFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, CardEntity>> saveCard({
    required String userId,
    required CardEntity card,
  }) async {
    try {
      final Map<String, dynamic> cardJson = card.toModel().toJson();

      await firestoreDatasource.saveCard(userId: userId, card: cardJson);

      return Right(card);
    } on Exception catch (e) {
      return Left(CommonFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteSet({
    required String userId,
    required String setId,
  }) async {
    try {
      await firestoreDatasource.deleteSet(userId: userId, setId: setId);

      return Right(unit);
    } catch (e) {
      return Left(CommonFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<SetEntity>>> getSets(String userId) async {
    try {
      final List<Map<String, dynamic>> rawSets = await firestoreDatasource
          .getSets(userId);
      final List<SetEntity> sets = rawSets
          .map((set) => SetModel.fromJson(set).toEntity())
          .toList();

      return Right(sets);
    } catch (e) {
      return Left(CommonFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveSet({
    required String userId,
    required SetEntity set,
  }) async {
    try {
      await firestoreDatasource.saveSet(
        userId: userId,
        set: set.toModel().toJson(),
      );

      return Right(unit);
    } catch (e) {
      return Left(CommonFailure(e.toString()));
    }
  }
}

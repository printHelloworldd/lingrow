import 'package:dartz/dartz.dart';
import 'package:lingrow/core/data/datasource/fcm_datasource.dart';
import 'package:lingrow/core/data/datasource/firestore_datasource.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/repository/firebase_messaging_repository.dart';

class FirebaseMessagingRepositoryImpl implements FirebaseMessagingRepository {
  final FcmDatasource fcmDatasource;
  final FirestoreDatasource firestoreDatasource;

  FirebaseMessagingRepositoryImpl({
    required this.fcmDatasource,
    required this.firestoreDatasource,
  });

  @override
  Future<Either<Failure, String>> initNotifications(String userID) async {
    try {
      final String newToken = await fcmDatasource.getFCMToken(userID);
      final String? savedToken = await firestoreDatasource.getToken(userID);

      if (newToken != savedToken) {
        await firestoreDatasource.saveToken(userID, newToken);
      }

      return Right(newToken);
    } on Exception catch (e) {
      return Left(CommonFailure(e.toString()));
    }
  }
}

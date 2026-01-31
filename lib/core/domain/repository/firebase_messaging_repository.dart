import 'package:dartz/dartz.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';

abstract class FirebaseMessagingRepository {
  Future<Either<Failure, String>> initNotifications(String userID);
}

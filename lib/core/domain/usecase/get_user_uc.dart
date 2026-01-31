import 'package:dartz/dartz.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/entity/user_entity.dart';
import 'package:lingrow/core/domain/repository/firestore_repository.dart';

class GetUserUc {
  final FirestoreRepository firestoreRepository;

  GetUserUc({required this.firestoreRepository});

  Future<Either<Failure, UserEntity>> call(String userId) async {
    return await firestoreRepository.getUserData(userId);
  }
}

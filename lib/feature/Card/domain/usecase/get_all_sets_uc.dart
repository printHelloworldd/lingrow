import 'package:dartz/dartz.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/repository/firestore_repository.dart';
import 'package:lingrow/feature/Auth/domain/repository/auth_repository.dart';
import 'package:lingrow/feature/Card/domain/entity/set_entity.dart';

class GetAllSetsUc {
  final FirestoreRepository firestoreRepository;
  final AuthRepository authRepository;

  GetAllSetsUc({
    required this.firestoreRepository,
    required this.authRepository,
  });

  Future<Either<Failure, List<SetEntity>>> call() async {
    final String? userId = authRepository.getCurrentUserID();
    if (userId == null) {
      return Left(CommonFailure("Current user id is null"));
    }

    return await firestoreRepository.getSets(userId);
  }
}

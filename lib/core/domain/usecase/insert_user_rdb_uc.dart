import 'package:dartz/dartz.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/entity/user_entity.dart';
import 'package:lingrow/core/domain/repository/firebase_messaging_repository.dart';
import 'package:lingrow/core/domain/repository/firestore_repository.dart';

class InsertUserRdbUc {
  final FirestoreRepository firestoreRepository;
  // final SupabaseRepository supabaseRepository;
  final FirebaseMessagingRepository firebaseMessagingRepository;

  InsertUserRdbUc({
    required this.firestoreRepository,
    required this.firebaseMessagingRepository,
  });

  Future<Either<Failure, Unit>> call({required UserEntity user}) async {
    final String userID = user.id;

    // upload profile image to supabase
    // if (user.profileImage != null) {
    //   if (user.profileImage!.isNotEmpty) {
    //     supabaseRepository.uploadProfileImage(userID, user.profileImage!);
    //   }
    // }

    final Either<Failure, String> result = await firebaseMessagingRepository
        .initNotifications(userID);
    final fcmToken = result.getOrElse(
      () => throw Left(CommonFailure("Failed to initialize FCM")),
    );

    return firestoreRepository.saveUser(user: user, fcmToken: fcmToken);
  }
}

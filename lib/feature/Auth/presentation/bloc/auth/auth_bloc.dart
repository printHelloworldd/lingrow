// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/entity/language_entity.dart';
import 'package:lingrow/core/domain/entity/language_level.dart';
import 'package:lingrow/core/domain/entity/user_entity.dart';
import 'package:lingrow/core/domain/usecase/init_notifications_uc.dart';
import 'package:lingrow/core/domain/usecase/insert_user_rdb_uc.dart';
import 'package:lingrow/feature/Auth/domain/usecase/check_email_verification_uc.dart';
import 'package:lingrow/feature/Auth/domain/usecase/google_sign_in_uc.dart';
import 'package:lingrow/feature/Auth/domain/usecase/reload_current_user_uc.dart';
import 'package:lingrow/feature/Auth/domain/usecase/send_psw_reset_email_uc.dart';
import 'package:lingrow/feature/Auth/domain/usecase/send_verification_email_uc.dart';
import 'package:lingrow/feature/Auth/domain/usecase/sign_in_uc.dart';
import 'package:lingrow/feature/Auth/domain/usecase/sign_out_uc.dart';
import 'package:lingrow/feature/Auth/domain/usecase/sign_up_uc.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SignUpUc signUp;
  final SignInUc signIn;
  final GoogleSignInUc googleSignIn;
  final InsertUserRdbUc insertUserRdb;
  final InitNotificationsUc initNotifications;
  final SendPswResetEmailUc sendPswResetEmail;
  final SendVerificationEmailUc sendVerificationEmail;
  final CheckEmailVerificationUc checkEmailVerification;
  final ReloadCurrentUserUc reloadCurrentUser;
  final SignOutUc signOut;

  bool isEmailVerified = false;

  AuthBloc({
    required this.signUp,
    required this.signIn,
    required this.googleSignIn,
    required this.insertUserRdb,
    required this.initNotifications,
    required this.sendPswResetEmail,
    required this.sendVerificationEmail,
    required this.checkEmailVerification,
    required this.reloadCurrentUser,
    required this.signOut,
  }) : super(AuthInitial()) {
    on<SignUp>((event, emit) async {
      try {
        emit(Authenticating());

        final Either<Failure, UserCredential> result = await signUp(
          event.email,
          event.password,
        );

        result.fold(
          (failure) {
            if (kDebugMode) {
              print("Failed to sign user up: ${failure.message}");
            }

            emit(AuthenticatingFailure(exception: failure.message));
          },
          (userCredential) {
            emit(
              Authenticated(
                userId: userCredential.user!.uid,
                userEmail: userCredential.user!.email!,
              ),
            );
          },
        );
      } finally {
        event.completer?.complete();
      }
    });

    on<CreateUser>((event, emit) async {
      try {
        emit(CreatingUser());

        final UserEntity user = UserEntity(
          id: event.id,
          email: event.email,
          languages: [],
        );
        await insertUserRdb(user: user);

        emit(CreatedUser(id: user.id));
      } catch (e) {
        if (kDebugMode) {
          print("Failed to create a user: $e");
        }
        emit(CreatingUserFailure());
      }
    });

    on<SignIn>((event, emit) async {
      try {
        emit(Authenticating());

        final Either<Failure, UserCredential> result = await signIn(
          event.email,
          event.password,
        );

        result.fold(
          (failure) {
            if (kDebugMode) {
              print("Failed to sign user in: ${failure.message}");
            }

            emit(AuthenticatingFailure(exception: failure.message));
          },
          (userCredential) {
            emit(
              Authenticated(
                userId: userCredential.user!.uid,
                userEmail: userCredential.user!.email!,
              ),
            );
          },
        );
      } catch (e) {
        emit(AuthenticatingFailure(exception: e));

        if (kDebugMode) {
          print("Failed to sign up: $e");
        }
      } finally {
        event.completer?.complete();
      }
    });

    on<SignInViaGoogle>((event, emit) async {
      try {
        emit(Authenticating());

        final Either<Failure, UserCredential> result = await googleSignIn();

        result.fold(
          (failure) {
            if (kDebugMode) {
              print("Failed to sign user up: ${failure.message}");
            }

            emit(AuthenticatingFailure(exception: failure.message));
          },
          (userCredential) {
            emit(
              Authenticated(
                userId: userCredential.user!.uid,
                userEmail: userCredential.user!.email!,
              ),
            );
          },
        );
      } catch (e) {
        emit(AuthenticatingFailure(exception: e));
      }
    });

    on<UpdateUser>((event, emit) async {
      emit(UpdatingUser());

      final List<LanguageEntity> userLanguages = event.user.languages;

      if (event.language != null && event.languageLevel != null) {
        final LanguageEntity newLanguage = LanguageEntity(
          name: event.language!,
          level: LanguageLevelX.fromLabel(event.languageLevel!),
        );

        final index = userLanguages.indexWhere(
          (l) => l.name == newLanguage.name,
        );

        if (index != -1) {
          userLanguages[index] = newLanguage;
        } else {
          userLanguages.add(newLanguage);
        }
      }
      final updatedUser = event.user.copyWith(languages: userLanguages);

      final result = await insertUserRdb(user: updatedUser);

      result.fold(
        (failure) {
          if (kDebugMode) {
            print("Failed to update the user: ${failure.message}");
          }
          return emit(UpdatingUserFailure(failure.message));
        },
        (_) {
          return emit(UpdatedUser(updatedUser: updatedUser));
        },
      );
    });

    on<InitNotifications>((event, emit) async {
      try {
        await initNotifications(event.userID);
      } catch (e) {
        if (kDebugMode) {
          print("Failed to initialize FCM: $e");
        }
      }
    });

    on<SendPasswordResetEmail>((event, emit) async {
      await sendPswResetEmail(event.email);
    });

    on<SendVerificationEmail>((event, emit) async {
      await sendVerificationEmail();
    });

    on<CheckEmailVerification>((event, emit) {
      isEmailVerified = checkEmailVerification();

      if (isEmailVerified) {
        emit(EmailVerified());
      }
    });

    on<ReloadCurrentUser>((event, emit) async {
      await reloadCurrentUser();
    });

    on<SignOutEvent>((event, emit) async {
      emit(SigningOut());

      final result = await signOut();

      if (result.isLeft()) {
        return emit(
          SigningOutFailure("Failed to sign out. Please contact support"),
        );
      }
    });
  }
}

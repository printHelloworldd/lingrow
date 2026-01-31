import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:lingrow/config/theme/cubit/theme_cubit.dart';
import 'package:lingrow/core/data/datasource/fcm_datasource.dart';
import 'package:lingrow/core/data/datasource/firestore_datasource.dart';
import 'package:lingrow/core/data/datasource/language_datasource.dart';
import 'package:lingrow/core/data/datasource/shared_preferences_datasource.dart';
import 'package:lingrow/core/data/repository/firebase_messaging_repository_impl.dart';
import 'package:lingrow/core/data/repository/firestore_repository_impl.dart';
import 'package:lingrow/core/data/repository/language_repository_impl.dart';
import 'package:lingrow/core/data/repository/shared_preferences_repository_impl.dart';
import 'package:lingrow/core/domain/usecase/get_current_language_uc.dart';
import 'package:lingrow/core/domain/usecase/get_font_uc.dart';
import 'package:lingrow/core/domain/usecase/get_languages_uc.dart';
import 'package:lingrow/core/domain/usecase/get_theme_uc.dart';
import 'package:lingrow/core/domain/usecase/get_user_uc.dart';
import 'package:lingrow/core/domain/usecase/init_notifications_uc.dart';
import 'package:lingrow/core/domain/usecase/insert_user_rdb_uc.dart';
import 'package:lingrow/core/domain/usecase/set_font_uc.dart';
import 'package:lingrow/core/domain/usecase/set_language_uc.dart';
import 'package:lingrow/core/domain/usecase/set_theme_uc.dart';
import 'package:lingrow/core/presentation/state/app_bloc.dart';
import 'package:lingrow/feature/Ai/data/datasource/text_generator_datasource.dart';
import 'package:lingrow/feature/Ai/data/repository/text_generator_repository_impl.dart';
import 'package:lingrow/feature/Ai/domain/usecases/generate_text_uc.dart';
import 'package:lingrow/feature/Ai/presentation/state/ai_bloc.dart';
import 'package:lingrow/feature/Auth/data/datasource/firebase_auth_datasource.dart';
import 'package:lingrow/feature/Auth/data/repository/auth_repository_impl.dart';
import 'package:lingrow/feature/Auth/domain/usecase/check_email_verification_uc.dart';
import 'package:lingrow/feature/Auth/domain/usecase/google_sign_in_uc.dart';
import 'package:lingrow/feature/Auth/domain/usecase/reload_current_user_uc.dart';
import 'package:lingrow/feature/Auth/domain/usecase/send_psw_reset_email_uc.dart';
import 'package:lingrow/feature/Auth/domain/usecase/send_verification_email_uc.dart';
import 'package:lingrow/feature/Auth/domain/usecase/sign_in_uc.dart';
import 'package:lingrow/feature/Auth/domain/usecase/sign_out_uc.dart';
import 'package:lingrow/feature/Auth/domain/usecase/sign_up_uc.dart';
import 'package:lingrow/feature/Auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:lingrow/feature/Card/domain/usecase/delete_card_uc.dart';
import 'package:lingrow/feature/Card/domain/usecase/delete_set_uc.dart';
import 'package:lingrow/core/domain/usecase/get_all_cards_uc.dart';
import 'package:lingrow/feature/Card/domain/usecase/get_all_sets_uc.dart';
import 'package:lingrow/feature/Card/domain/usecase/save_card_uc.dart';
import 'package:lingrow/feature/Card/domain/usecase/save_set_uc.dart';
import 'package:lingrow/feature/Card/domain/usecase/update_card_uc.dart';
import 'package:lingrow/feature/Card/presentation/state/card_bloc.dart';
import 'package:lingrow/feature/subscription/data/datasource/revenuecat_datasource.dart';

// TODO: Refactor

final sl = GetIt.instance;

Future<void> init() async {
  await _initDatasources();
  await _initRepositories();
  await _initUsecases();
  await _initStateProviders();
}

Future<void> _initDatasources() async {
  sl.registerLazySingleton<FirestoreDatasource>(() => FirestoreDatasource());
  sl.registerLazySingleton<FcmDatasource>(() => FcmDatasource());
  sl.registerLazySingleton<FirebaseAuthDatasource>(
    () => FirebaseAuthDatasource(),
  );
  sl.registerLazySingleton<TextGeneratorDatasource>(
    () => TextGeneratorDatasource(Dio()),
  );
  sl.registerLazySingleton<LanguageDatasource>(() => LanguageDatasource(Dio()));
  sl.registerLazySingleton<SharedPreferencesDatasource>(
    () => SharedPreferencesDatasource(),
  );
  sl.registerLazySingleton<RevenuecatDatasource>(() => RevenuecatDatasource());
}

Future<void> _initRepositories() async {
  sl.registerLazySingleton<FirestoreRepositoryImpl>(
    () =>
        FirestoreRepositoryImpl(firestoreDatasource: sl<FirestoreDatasource>()),
  );

  sl.registerLazySingleton<FirebaseMessagingRepositoryImpl>(
    () => FirebaseMessagingRepositoryImpl(
      fcmDatasource: sl<FcmDatasource>(),
      firestoreDatasource: sl<FirestoreDatasource>(),
    ),
  );

  sl.registerLazySingleton<AuthRepositoryImpl>(
    () => AuthRepositoryImpl(
      firebaseAuthDatasource: sl<FirebaseAuthDatasource>(),
    ),
  );

  sl.registerLazySingleton<TextGeneratorRepositoryImpl>(
    () => TextGeneratorRepositoryImpl(
      textGeneratorDatasource: sl<TextGeneratorDatasource>(),
      firebaseAuthDatasource: sl<FirebaseAuthDatasource>(),
      revenuecatDatasource: sl<RevenuecatDatasource>(),
    ),
  );

  sl.registerLazySingleton<LanguageRepositoryImpl>(
    () => LanguageRepositoryImpl(
      languageDatasource: sl<LanguageDatasource>(),
      firebaseAuthDatasource: sl<FirebaseAuthDatasource>(),
    ),
  );

  sl.registerLazySingleton<SharedPreferencesRepositoryImpl>(
    () => SharedPreferencesRepositoryImpl(
      sharedPreferencesDatasource: sl<SharedPreferencesDatasource>(),
    ),
  );
}

Future<void> _initUsecases() async {
  sl.registerLazySingleton<SignInUc>(() => SignInUc(sl<AuthRepositoryImpl>()));

  sl.registerLazySingleton<SignUpUc>(
    () => SignUpUc(authRepository: sl<AuthRepositoryImpl>()),
  );

  sl.registerLazySingleton<SignOutUc>(
    () => SignOutUc(authRepository: sl<AuthRepositoryImpl>()),
  );

  sl.registerLazySingleton<SendPswResetEmailUc>(
    () => SendPswResetEmailUc(authRepository: sl<AuthRepositoryImpl>()),
  );

  sl.registerLazySingleton<InsertUserRdbUc>(
    () => InsertUserRdbUc(
      firestoreRepository: sl<FirestoreRepositoryImpl>(),
      firebaseMessagingRepository: sl<FirebaseMessagingRepositoryImpl>(),
    ),
  );

  sl.registerLazySingleton<InitNotificationsUc>(
    () =>
        InitNotificationsUc(repository: sl<FirebaseMessagingRepositoryImpl>()),
  );

  sl.registerLazySingleton<GoogleSignInUc>(
    () => GoogleSignInUc(sl<AuthRepositoryImpl>()),
  );

  sl.registerLazySingleton<SendVerificationEmailUc>(
    () => SendVerificationEmailUc(authRepository: sl<AuthRepositoryImpl>()),
  );

  sl.registerLazySingleton<CheckEmailVerificationUc>(
    () => CheckEmailVerificationUc(authRepository: sl<AuthRepositoryImpl>()),
  );

  sl.registerLazySingleton<ReloadCurrentUserUc>(
    () => ReloadCurrentUserUc(authRepository: sl<AuthRepositoryImpl>()),
  );

  sl.registerLazySingleton<SaveCardUc>(
    () => SaveCardUc(
      firestoreRepository: sl<FirestoreRepositoryImpl>(),
      authRepository: sl<AuthRepositoryImpl>(),
    ),
  );

  sl.registerLazySingleton<DeleteCardUc>(
    () => DeleteCardUc(
      firestoreRepository: sl<FirestoreRepositoryImpl>(),
      authRepository: sl<AuthRepositoryImpl>(),
    ),
  );

  sl.registerLazySingleton<UpdateCardUc>(
    () => UpdateCardUc(
      firestoreRepository: sl<FirestoreRepositoryImpl>(),
      authRepository: sl<AuthRepositoryImpl>(),
    ),
  );

  sl.registerLazySingleton<GetUserUc>(
    () => GetUserUc(firestoreRepository: sl<FirestoreRepositoryImpl>()),
  );

  sl.registerLazySingleton<GetAllCardsUc>(
    () => GetAllCardsUc(firestoreRepository: sl<FirestoreRepositoryImpl>()),
  );

  sl.registerLazySingleton<GenerateTextUc>(
    () => GenerateTextUc(
      textGeneratorRepository: sl<TextGeneratorRepositoryImpl>(),
    ),
  );

  sl.registerLazySingleton<GetLanguagesUc>(
    () => GetLanguagesUc(languageRepository: sl<LanguageRepositoryImpl>()),
  );

  sl.registerLazySingleton<SaveSetUc>(
    () => SaveSetUc(
      firestoreRepository: sl<FirestoreRepositoryImpl>(),
      authRepository: sl<AuthRepositoryImpl>(),
    ),
  );

  sl.registerLazySingleton<DeleteSetUc>(
    () => DeleteSetUc(
      firestoreRepository: sl<FirestoreRepositoryImpl>(),
      authRepository: sl<AuthRepositoryImpl>(),
    ),
  );

  sl.registerLazySingleton<GetAllSetsUc>(
    () => GetAllSetsUc(
      firestoreRepository: sl<FirestoreRepositoryImpl>(),
      authRepository: sl<AuthRepositoryImpl>(),
    ),
  );

  sl.registerLazySingleton<SetLanguageUc>(
    () => SetLanguageUc(repository: sl<SharedPreferencesRepositoryImpl>()),
  );

  sl.registerLazySingleton<GetCurrentLanguageUc>(
    () =>
        GetCurrentLanguageUc(repository: sl<SharedPreferencesRepositoryImpl>()),
  );

  sl.registerLazySingleton<SetThemeUc>(
    () => SetThemeUc(repository: sl<SharedPreferencesRepositoryImpl>()),
  );

  sl.registerLazySingleton<GetThemeUc>(
    () => GetThemeUc(repository: sl<SharedPreferencesRepositoryImpl>()),
  );

  sl.registerLazySingleton<SetFontUc>(
    () => SetFontUc(repository: sl<SharedPreferencesRepositoryImpl>()),
  );

  sl.registerLazySingleton<GetFontUc>(
    () => GetFontUc(repository: sl<SharedPreferencesRepositoryImpl>()),
  );
}

Future<void> _initStateProviders() async {
  sl.registerFactory<ThemeCubit>(
    () => ThemeCubit(
      sl<SetFontUc>(),
      sl<SetThemeUc>(),
      sl<GetThemeUc>(),
      sl<GetFontUc>(),
    ),
  );

  sl.registerFactory<AuthBloc>(
    () => AuthBloc(
      signIn: sl<SignInUc>(),
      signUp: sl<SignUpUc>(),
      signOut: sl<SignOutUc>(),
      sendPswResetEmail: sl<SendPswResetEmailUc>(),
      insertUserRdb: sl<InsertUserRdbUc>(),
      initNotifications: sl<InitNotificationsUc>(),
      googleSignIn: sl<GoogleSignInUc>(),
      sendVerificationEmail: sl<SendVerificationEmailUc>(),
      checkEmailVerification: sl<CheckEmailVerificationUc>(),
      reloadCurrentUser: sl<ReloadCurrentUserUc>(),
    ),
  );
  sl.registerFactory<CardBloc>(
    () => CardBloc(
      sl<SaveCardUc>(),
      sl<DeleteCardUc>(),
      sl<UpdateCardUc>(),
      sl<SaveSetUc>(),
      sl<DeleteSetUc>(),
    ),
  );
  sl.registerFactory<AppBloc>(
    () => AppBloc(
      sl<GetUserUc>(),
      sl<GetAllCardsUc>(),
      sl<GetLanguagesUc>(),
      sl<GetAllSetsUc>(),
      sl<SetLanguageUc>(),
      sl<GetCurrentLanguageUc>(),
    ),
  );
  sl.registerFactory<AiBloc>(() => AiBloc(sl<GenerateTextUc>()));
}

part of 'app_bloc.dart';

sealed class AppState extends Equatable {
  const AppState();

  @override
  List<Object> get props => [];
}

final class AppInitial extends AppState {}

sealed class StartingApp extends AppState {}

final class GettingUser extends StartingApp {}

final class GettingCards extends StartingApp {}

final class GettingSets extends StartingApp {}

final class StartingAppFailure extends AppState {
  final Object? exception;

  const StartingAppFailure(this.exception);
}

final class StartedApp extends AppState {
  final UserEntity user;
  final List<CardEntity> cards;
  final List<LanguageDtoEntity> languages;

  const StartedApp({
    required this.user,
    required this.cards,
    required this.languages,
  });
}

final class GettingLanguages extends AppState {}

final class LanguageSet extends AppState {
  final LanguageEntity language;

  const LanguageSet({required this.language});

  @override
  List<Object> get props => [language];
}

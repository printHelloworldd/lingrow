part of 'app_bloc.dart';

sealed class AppEvent extends Equatable {
  const AppEvent();

  @override
  List<Object> get props => [];
}

class StartApp extends AppEvent {
  final String userId;

  const StartApp({required this.userId});
}

class SetLanguage extends AppEvent {
  final LanguageEntity language;

  const SetLanguage({required this.language});

  @override
  List<Object> get props => [language];
}

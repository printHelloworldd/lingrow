part of 'theme_cubit.dart';

sealed class ThemeState {}

final class ThemeInitial extends ThemeState {}

final class ThemeLoading extends ThemeState {}

final class ThemeLoaded extends ThemeState {
  final ThemeData themeData;

  ThemeLoaded({required this.themeData});
}

// final class SetTheme extends ThemeState {
//   final ThemeData theme;

//   const SetTheme({required this.theme});

//   @override
//   List<Object> get props => [theme];
// }

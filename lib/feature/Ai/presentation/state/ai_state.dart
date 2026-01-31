part of 'ai_bloc.dart';

sealed class AiState extends Equatable {
  const AiState();

  @override
  List<Object> get props => [];
}

final class AiInitial extends AiState {}

final class TextGenerated extends AiState {
  final String text;

  const TextGenerated({required this.text});

  @override
  List<Object> get props => [text];
}

final class GeneratingText extends AiState {}

final class GeneratingTextFailure extends AiState {
  final Object? exception;

  const GeneratingTextFailure(this.exception);
}

final class DailyLimitFailure extends AiState {
  final Object? exception;

  const DailyLimitFailure(this.exception);
}

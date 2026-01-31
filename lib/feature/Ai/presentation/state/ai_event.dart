part of 'ai_bloc.dart';

sealed class AiEvent extends Equatable {
  const AiEvent();

  @override
  List<Object> get props => [];
}

final class GenerateText extends AiEvent {
  final LanguageEntity currentLanguage;
  final List<CardEntity>? allCards;

  const GenerateText({required this.currentLanguage, required this.allCards});
}

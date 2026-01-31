// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lingrow/core/domain/entity/failures/daily_limit_exceeded_failure.dart';
import 'package:lingrow/core/domain/entity/language_entity.dart';

import 'package:lingrow/feature/Ai/domain/usecases/generate_text_uc.dart';
import 'package:lingrow/feature/Card/domain/entity/card_entity.dart';

part 'ai_event.dart';
part 'ai_state.dart';

class AiBloc extends Bloc<AiEvent, AiState> {
  final GenerateTextUc generateText;

  String cachedText = "";

  AiBloc(this.generateText) : super(AiInitial()) {
    on<GenerateText>((event, emit) async {
      emit(GeneratingText());

      final result = await generateText(
        language: event.currentLanguage,
        allCards: event.allCards,
      );

      result.fold(
        (failure) {
          if (failure is DailyLimitExceededFailure) {
            return emit(DailyLimitFailure(failure.message));
          }

          return emit(
            GeneratingTextFailure(
              "Failed to generate a story. Try again later",
            ),
          );
        },
        (text) {
          cachedText = text;
          emit(TextGenerated(text: text));
        },
      );
    });
  }
}

// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lingrow/core/domain/entity/language_dto_entity.dart';

import 'package:lingrow/core/domain/entity/language_entity.dart';
import 'package:lingrow/core/domain/entity/user_entity.dart';
import 'package:lingrow/core/domain/usecase/get_current_language_uc.dart';
import 'package:lingrow/core/domain/usecase/get_languages_uc.dart';
import 'package:lingrow/core/domain/usecase/get_user_uc.dart';
import 'package:lingrow/core/domain/usecase/set_language_uc.dart';
import 'package:lingrow/feature/Card/domain/entity/card_entity.dart';
import 'package:lingrow/feature/Card/domain/entity/set_entity.dart';
import 'package:lingrow/core/domain/usecase/get_all_cards_uc.dart';
import 'package:lingrow/feature/Card/domain/usecase/get_all_sets_uc.dart';

part 'app_event.dart';
part 'app_state.dart';

class AppBloc extends Bloc<AppEvent, AppState> {
  final GetUserUc getUser;
  final GetAllCardsUc getAllCards;
  final GetLanguagesUc getLanguages;
  final GetAllSetsUc getAllSets;
  final SetLanguageUc setLanguage;
  final GetCurrentLanguageUc getCurrentLanguage;

  UserEntity? _cachedUser;
  List<CardEntity>? _cachedCards;
  LanguageEntity? _currentLanguage;
  List<LanguageDtoEntity>? _cachedLanguages;
  List<SetEntity>? _cachedSets;

  UserEntity? get user => _cachedUser;
  List<CardEntity>? get cards => _cachedCards;
  LanguageEntity? get language => _currentLanguage;
  List<LanguageDtoEntity>? get languages => _cachedLanguages;
  List<SetEntity>? get sets => _cachedSets;

  set user(UserEntity? value) {
    _cachedUser = value;
  }

  AppBloc(
    this.getUser,
    this.getAllCards,
    this.getLanguages,
    this.getAllSets,
    this.setLanguage,
    this.getCurrentLanguage,
  ) : super(AppInitial()) {
    on<StartApp>((event, emit) async {
      emit(GettingUser());

      final userDataResult = await getUser(event.userId);

      userDataResult.fold(
        (failure) {
          return emit(StartingAppFailure("Failed to get user data"));
        },
        (user) {
          _cachedUser = user;
        },
      );

      emit(GettingCards());

      final cardsDataResult = await getAllCards(event.userId);

      cardsDataResult.fold(
        (failure) {
          return emit(StartingAppFailure("Failed to get cards"));
        },
        (cards) {
          _cachedCards = cards;
        },
      );

      emit(GettingLanguages());

      final languagesDataResult = await getLanguages();

      languagesDataResult.fold(
        (failure) {
          return emit(StartingAppFailure("Failed to get languages"));
        },
        (languages) {
          _cachedLanguages = languages;
        },
      );

      final currentLanguageResult = await getCurrentLanguage();

      currentLanguageResult.fold(
        (failure) {
          if (kDebugMode) {
            print(failure.message);
          }

          if (_cachedUser!.languages.isNotEmpty) {
            final LanguageEntity userFirstLang = _cachedUser!.languages.first;
            _currentLanguage = userFirstLang;
            setLanguage(userFirstLang);
          }
        },
        (lang) {
          _currentLanguage = lang;
        },
      );

      // emit(GettingSets());

      // final setsDataResult = await getAllSets();

      // setsDataResult.fold(
      //   (failure) {
      //     return emit(StartingAppFailure("Failed to get sets"));
      //   },
      //   (sets) {
      //     _cachedSets = sets;
      //   },
      // );

      return emit(
        StartedApp(
          user: _cachedUser!,
          cards: _cachedCards!,
          languages: _cachedLanguages!,
        ),
      );
    });

    on<SetLanguage>((event, emit) {
      _currentLanguage = event.language;
      setLanguage(event.language);
      emit(LanguageSet(language: event.language));
    });
  }
}

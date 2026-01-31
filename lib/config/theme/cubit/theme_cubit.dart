import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lingrow/config/font/app_font.dart';
import 'package:lingrow/config/theme/app_theme.dart';
import 'package:lingrow/core/domain/usecase/get_font_uc.dart';
import 'package:lingrow/core/domain/usecase/get_theme_uc.dart';
import 'package:lingrow/core/domain/usecase/set_font_uc.dart';
import 'package:lingrow/core/domain/usecase/set_theme_uc.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeData> {
  final SetThemeUc setThemeUc;
  final SetFontUc setFontUc;
  final GetThemeUc getThemeUc;
  final GetFontUc getFontUc;

  AppTheme? _appTheme;
  AppFont? _appFont;

  AppTheme? get theme => _appTheme;
  AppFont? get font => _appFont;

  ThemeCubit(this.setFontUc, this.setThemeUc, this.getThemeUc, this.getFontUc)
    : super(AppThemeData.themes[AppTheme.lightTheme]!) {
    init();
  }

  Future<void> init() async {
    // emit(ThemeLoading());

    final themeResult = await getThemeUc();
    final fontResult = await getFontUc();

    final String themeName = themeResult.getOrElse(
      () => AppTheme.lightTheme.name,
    );
    final String fontName = fontResult.getOrElse(
      () => AppFont.pixelifySans.name,
    );

    final AppTheme theme = AppTheme.values.firstWhere(
      (t) => t.name == themeName,
    );
    final AppFont font = AppFont.values.firstWhere((f) => f.name == fontName);

    _appTheme = theme;
    _appFont = font;

    final newThemeData = AppThemeData.buildTheme(theme, font);

    // emit(ThemeLoaded(themeData: newThemeData));
    emit(newThemeData);
  }

  Future<void> setTheme(AppTheme theme) async {
    final newThemeData = AppThemeData.buildTheme(
      theme,
      _appFont ?? AppFont.pixelifySans,
    );

    final result = await setThemeUc(theme.name);
    result.fold(
      (failure) {
        if (kDebugMode) {
          print(failure.message);
        }
      },
      (t) {
        if (kDebugMode) {
          print("Saved theme is $t");
        }
      },
    );

    _appTheme = theme;

    // emit(ThemeLoaded(themeData: newThemeData));
    emit(newThemeData);
  }

  Future<void> setFont(AppFont font) async {
    final currentTheme = _appTheme ?? AppTheme.lightTheme;
    final newThemeData = AppThemeData.buildTheme(currentTheme, font);

    final result = await setFontUc(font.name);
    result.fold(
      (failure) {
        if (kDebugMode) {
          print(failure.message);
        }
      },
      (f) {
        if (kDebugMode) {
          print("Saved font is $f");
        }
      },
    );

    _appFont = font;

    // emit(ThemeLoaded(themeData: newThemeData));
    emit(newThemeData);
  }
}

import 'package:flutter/material.dart';
import 'package:lingrow/config/font/app_font.dart';
import 'package:lingrow/config/theme/extension/app_colors.dart';
import 'package:lingrow/config/theme/extension/app_snack_bar_theme.dart';
import 'package:lingrow/config/theme/extension/o_auth_button_theme.dart';
import 'package:lingrow/config/theme/extension/snack_bar_style.dart';

enum AppTheme { lightTheme, darkTheme, mineShaftLight, mineShaftDark }

extension AppThemeX on AppTheme {
  static String getThemeLabel(AppTheme theme) {
    switch (theme) {
      case AppTheme.lightTheme:
        return 'Light';
      case AppTheme.darkTheme:
        return 'Dark';
      case AppTheme.mineShaftLight:
        return 'Mine Shaft Light';
      case AppTheme.mineShaftDark:
        return 'Mine Shaft Dark';
    }
  }
}

class AppThemeData {
  static final lightColors = AppColors(
    primary: Colors.black,
    secondary: Colors.white,
    background: Colors.white,
    surface: Colors.grey[700]!,
    surfaceHighlight: Colors.grey[500]!,
    hint: Colors.grey[800]!,
    text: Colors.black,
  );

  static final darkColors = AppColors(
    primary: Colors.white,
    secondary: Colors.black,
    background: Colors.black,
    surface: Colors.grey[400]!,
    surfaceHighlight: Colors.grey[300]!,
    hint: Colors.grey[500]!,
    text: Colors.white,
  );

  static final mineShaftLightColors = AppColors(
    primary: Color(0xFFA68763),
    secondary: Color(0xFFD7C9AE),
    background: Color(0xFFEAE0D2),
    surface: Color.fromARGB(143, 45, 45, 45),
    surfaceHighlight: Color(0xFFEAE0D2),
    hint: Color.fromARGB(143, 45, 45, 45),
    text: Color(0xFF2D2D2D),
  );

  static final mineShaftDarkColors = AppColors(
    primary: Color(0xFFA68763),
    secondary: Color.fromARGB(255, 74, 74, 74),
    background: Color(0xFF2D2D2D),
    surface: Color.fromARGB(188, 215, 201, 174),
    surfaceHighlight: Color.fromARGB(255, 74, 74, 74),
    hint: Color.fromARGB(188, 215, 201, 174),
    text: Color(0xFFEAE0D2),
  );

  static ThemeData buildTheme(AppTheme theme, AppFont font) {
    final AppColors colors;

    switch (theme) {
      case AppTheme.lightTheme:
        colors = lightColors;
      case AppTheme.darkTheme:
        colors = darkColors;
      case AppTheme.mineShaftLight:
        colors = mineShaftLightColors;
      case AppTheme.mineShaftDark:
        colors = mineShaftDarkColors;
    }

    final brightness =
        theme == AppTheme.lightTheme || theme == AppTheme.mineShaftLight
        ? Brightness.light
        : Brightness.dark;

    final fontFamily = font.label;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: colors.background,
      fontFamily: fontFamily, // Устанавливаем глобальный шрифт
      colorScheme: ColorScheme.fromSeed(
        seedColor: colors.primary,
        brightness: brightness,
        primary: colors.primary,
        secondary: colors.secondary,
        surface: colors.background,
      ),
      primaryColor: colors.primary,
      textSelectionTheme: TextSelectionThemeData(cursorColor: colors.primary),
      textTheme: _buildTextTheme(colors.text, fontFamily),
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(Colors.transparent),
          textStyle: WidgetStateProperty.all(
            TextStyle(
              fontFamily: fontFamily,
              color: colors.text,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.background,
        titleTextStyle: TextStyle(
          fontFamily: fontFamily,
          color: colors.text,
          fontSize: 22,
        ),
        contentTextStyle: TextStyle(
          fontFamily: fontFamily,
          color: colors.text,
          fontSize: 16,
        ),
      ),
      hintColor: colors.hint,
      progressIndicatorTheme: ProgressIndicatorThemeData(color: colors.primary),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        titleTextStyle: TextStyle(
          fontFamily: fontFamily,
          color: colors.secondary,
          fontSize: 24,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        fillColor: colors.background,
        filled: true,
        hintStyle: TextStyle(fontFamily: fontFamily, color: colors.hint),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: colors.surfaceHighlight, width: 2.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: colors.primary, width: 2.0),
        ),
      ),
    ).copyWith(
      extensions: [
        AppColors(
          primary: colors.primary,
          secondary: colors.secondary,
          background: colors.background,
          surface: colors.surface,
          surfaceHighlight: colors.surfaceHighlight,
          hint: colors.hint,
          text: colors.text,
        ),
        OAuthButtonTheme(
          decoration: BoxDecoration(
            border: Border.all(color: colors.primary, width: 2.0),
            borderRadius: BorderRadius.circular(16),
            color: colors.primary,
          ),
          padding: const EdgeInsets.all(20),
        ),
        AppSnackBarTheme(
          error: SnackBarStyle(
            backgroundColor: Colors.red[600]!,
            textColor: Colors.black,
            fontSize: 16,
          ),
          warning: SnackBarStyle(
            backgroundColor: Colors.yellow[600]!,
            textColor: Colors.black,
            fontSize: 16,
          ),
          success: SnackBarStyle(
            backgroundColor: Colors.green[600]!,
            textColor: Colors.black,
            fontSize: 16,
          ),
          padding: EdgeInsetsGeometry.symmetric(
            horizontal: 16.0,
            vertical: 8.0,
          ),
        ),
      ],
    );
  }

  static TextTheme _buildTextTheme(Color textColor, String fontFamily) {
    return TextTheme(
      displayLarge: TextStyle(fontFamily: fontFamily, color: textColor),
      displayMedium: TextStyle(fontFamily: fontFamily, color: textColor),
      displaySmall: TextStyle(fontFamily: fontFamily, color: textColor),
      headlineLarge: TextStyle(fontFamily: fontFamily, color: textColor),
      headlineMedium: TextStyle(fontFamily: fontFamily, color: textColor),
      headlineSmall: TextStyle(fontFamily: fontFamily, color: textColor),
      titleLarge: TextStyle(fontFamily: fontFamily, color: textColor),
      titleMedium: TextStyle(fontFamily: fontFamily, color: textColor),
      titleSmall: TextStyle(fontFamily: fontFamily, color: textColor),
      bodyLarge: TextStyle(fontFamily: fontFamily, color: textColor),
      bodyMedium: TextStyle(fontFamily: fontFamily, color: textColor),
      bodySmall: TextStyle(fontFamily: fontFamily, color: textColor),
      labelLarge: TextStyle(fontFamily: fontFamily, color: textColor),
      labelMedium: TextStyle(fontFamily: fontFamily, color: textColor),
      labelSmall: TextStyle(fontFamily: fontFamily, color: textColor),
    );
  }

  // Оставляем для обратной совместимости
  static final Map<AppTheme, ThemeData> themes = {
    AppTheme.lightTheme: buildTheme(AppTheme.lightTheme, AppFont.doto),
    AppTheme.darkTheme: buildTheme(AppTheme.darkTheme, AppFont.doto),
  };
}

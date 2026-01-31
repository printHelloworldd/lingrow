import 'package:flutter/material.dart';
import 'package:lingrow/config/font/app_font.dart';

class CustomFonts {
  static TextStyle doto({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
  }) {
    return TextStyle(
      fontFamily: "Doto",
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
    );
  }

  static TextStyle pixelifySans({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
  }) {
    return TextStyle(
      fontFamily: "Pixelify Sans",
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
    );
  }

  static TextStyle jersey10({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
  }) {
    return TextStyle(
      fontFamily: "Jersey 10",
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
    );
  }

  static TextStyle byFont(
    AppFont font, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
  }) {
    switch (font) {
      case AppFont.pixelifySans:
        return pixelifySans(
          color: color,
          fontSize: fontSize,
          fontWeight: fontWeight,
        );
      case AppFont.doto:
        return doto(color: color, fontSize: fontSize, fontWeight: fontWeight);
      case AppFont.jersey10:
        return jersey10(
          color: color,
          fontSize: fontSize,
          fontWeight: fontWeight,
        );
    }
  }
}

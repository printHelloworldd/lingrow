enum AppFont { doto, pixelifySans, jersey10 }

extension AppFontX on AppFont {
  String get label {
    switch (this) {
      case AppFont.doto:
        return 'Doto';
      case AppFont.pixelifySans:
        return 'Pixelify Sans';
      case AppFont.jersey10:
        return 'Jersey 10';
    }
  }
}

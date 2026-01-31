enum LanguageLevel { a1, a2, b1, b2, c1, c2 }

extension LanguageLevelX on LanguageLevel {
  String get label {
    switch (this) {
      case LanguageLevel.a1:
        return 'Beginner (A1)';
      case LanguageLevel.a2:
        return 'Elementary (A2)';
      case LanguageLevel.b1:
        return 'Intermediate (B1)';
      case LanguageLevel.b2:
        return 'Upper Intermediate (B2)';
      case LanguageLevel.c1:
        return 'Advanced (C1)';
      case LanguageLevel.c2:
        return 'Proficient (C2)';
    }
  }

  static LanguageLevel fromLabel(String level) {
    switch (level) {
      case "Beginner (A1)":
        return LanguageLevel.a1;
      case "Elementary (A2)":
        return LanguageLevel.a2;
      case "Intermediate (B1)":
        return LanguageLevel.b1;
      case "Upper Intermediate (B2)":
        return LanguageLevel.b2;
      case "Advanced (C1)":
        return LanguageLevel.c1;
      case "Proficient (C2)":
        return LanguageLevel.c2;
      default:
        throw ArgumentError('Unknown language level: $level');
    }
  }
}

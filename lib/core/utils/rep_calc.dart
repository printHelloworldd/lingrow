import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:lingrow/feature/Card/domain/entity/card_entity.dart';

class RepCalc {
  static Map<String, List<CardEntity>> getCardsToRepeat(
    List<CardEntity> allCards,
  ) {
    final List<CardEntity> studiedCards = [];
    final List<CardEntity> archivedCards = [];

    for (var card in allCards) {
      final int repCount = card.repCount ?? 0;
      final DateTime today = DateTime.now();

      final int y = (2.5 * repCount + 1).round();
      final DateTime nextRepTime =
          card.repeatedAt?.add(Duration(days: y)) ?? today;

      if (repCount == 0 ||
          nextRepTime.isBefore(today) ||
          nextRepTime.isAtSameMomentAs(today)) {
        studiedCards.add(card);
      } else {
        archivedCards.add(card);
      }
    }

    return {"studyCards": studiedCards, "archivedCards": archivedCards};
  }

  // static int resetRepCount(CardEntity card) {
  //   final int t = DateTime.now().difference(card.repeatedAt!).inDays;
  //   final int repCount = card.repCount ?? 0;
  //   final int y = (2.5 * repCount + 1).round();

  //   final double rExpected = pow(e, -(y / repCount)).toDouble();
  //   final double rActual = pow(e, -(t / repCount)).toDouble();

  //   final double k = rExpected / rActual;

  //   return (repCount / k).round();
  // }

  static int resetRepCount(int repCount, DateTime repeatedAt) {
    final int t = DateTime.now().difference(repeatedAt).inDays;
    if (kDebugMode) {
      print("t = $t");
    }
    final int y = (2.5 * repCount + 1).round();
    if (kDebugMode) {
      print("y = $y");
    }

    if (y >= t) {
      return repCount;
    }

    final double rExpected = pow(e, -(y / repCount)).toDouble();
    final double rActual = pow(e, -(t / repCount)).toDouble();
    if (kDebugMode) {
      print("R(e) = $rExpected");
      print("R(a) = $rActual");
    }

    final double k = rExpected / rActual;
    if (kDebugMode) {
      print("k = $k");
    }

    return (repCount / k).round();
  }

  static int getY(int repCount) {
    return (2.5 * repCount + 1).round();
  }
}

// class to work with Euler’s value
class CalculateEuler {
  // method to calculate ‘e’
  void calculateEuler() {
    // taking a specific constant named special_constant to calculate ‘e’
    int specialConstant = 99999991726;

    // calculating ‘e’ without Math library’s assistance
    num calculatedEuler = pow((1 + (1 / specialConstant)), specialConstant);

    // displaying the calculated (approximate) ‘e’
    if (kDebugMode) {
      print("My Calculation: $calculatedEuler");
    }
  }
}

void main() {
  // taking an instance of CalculateEuler class
  CalculateEuler euler = CalculateEuler();

  // calling the method on the instance
  euler.calculateEuler();

  // displaying the original value of ‘e’ from Dart’s Math library
  if (kDebugMode) {
    print("Actual e: $e");
  }
  // print(exp(1)) displays the same value of ‘e’
}

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:lingrow/config/theme/extension/app_theme_extension.dart';
import 'package:lingrow/config/theme/extension/snack_bar_style.dart';
import 'package:lingrow/config/theme/theme_getter.dart';

class Message {
  static void showErrorMessage(BuildContext context, String message) {
    final SnackBarStyle errorSnackBarStyle =
        context.theme.appSnackBarTheme.error;

    Fluttertoast.showToast(
      msg: message,
      // toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: errorSnackBarStyle.backgroundColor,
      textColor: errorSnackBarStyle.textColor,
      fontSize: errorSnackBarStyle.fontSize,
    );
  }

  static void showWarningMessage(BuildContext context, String message) {
    final SnackBarStyle warningSnackBarStyle =
        context.theme.appSnackBarTheme.warning;

    Fluttertoast.showToast(
      msg: message,
      // toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: warningSnackBarStyle.backgroundColor,
      textColor: warningSnackBarStyle.textColor,
      fontSize: warningSnackBarStyle.fontSize,
    );
  }

  static void showSuccessMessage(BuildContext context, String message) {
    final SnackBarStyle successSnackBarStyle =
        context.theme.appSnackBarTheme.success;

    Fluttertoast.showToast(
      msg: message,
      // toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: successSnackBarStyle.backgroundColor,
      textColor: successSnackBarStyle.textColor,
      fontSize: successSnackBarStyle.fontSize,
    );
  }

  static void showAlertDialog(
    BuildContext context,
    String title,
    String content,
    List<Widget> actions,
  ) {
    showAdaptiveDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          content: Text(content),
          actions: actions,
        );
      },
    );
  }
}

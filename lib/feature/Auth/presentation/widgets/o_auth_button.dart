import 'package:flutter/material.dart';
import 'package:lingrow/config/theme/extension/app_colors.dart';
import 'package:lingrow/config/theme/extension/app_theme_extension.dart';
import 'package:lingrow/config/theme/extension/o_auth_button_theme.dart';
import 'package:lingrow/config/theme/theme_getter.dart';

class OAuthButton extends StatefulWidget {
  final Function onTap;
  // final String iconPath;
  final Widget child;

  const OAuthButton({
    super.key,
    required this.onTap,
    // required this.iconPath,
    required this.child,
  });

  @override
  State<OAuthButton> createState() => _OAuthButtonState();
}

class _OAuthButtonState extends State<OAuthButton> {
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    final OAuthButtonTheme buttonTheme = context.theme
        .extension<OAuthButtonTheme>()!;
    final AppColors appColors = context.theme.appColors;

    return GestureDetector(
      onTap: () async {
        setState(() {
          isPressed = !isPressed;
        });

        await Future.delayed(Duration(milliseconds: 300));

        setState(() {
          isPressed = !isPressed;
        });

        widget.onTap();
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: buttonTheme.padding,
        decoration: !isPressed
            ? buttonTheme.decoration
            : buttonTheme.decoration.copyWith(color: appColors.background),
        child: widget.child,
      ),
    );
  }
}

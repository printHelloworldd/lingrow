// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:lingrow/config/theme/extension/app_colors.dart';
import 'package:lingrow/config/theme/extension/app_theme_extension.dart';
import 'package:lingrow/config/theme/theme_getter.dart';

class CustomTextButton extends StatefulWidget {
  final String text;
  final Function onTap;

  const CustomTextButton({super.key, required this.text, required this.onTap});

  @override
  State<CustomTextButton> createState() => _CustomTextButtonState();
}

class _CustomTextButtonState extends State<CustomTextButton> {
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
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
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: isPressed ? appColors.background : appColors.primary,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(width: 2.0, color: appColors.primary),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              widget.text,
              style: TextStyle(
                fontSize: 24,
                color: isPressed ? appColors.text : appColors.secondary,
                // fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

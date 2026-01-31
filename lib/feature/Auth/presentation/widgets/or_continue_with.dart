import 'package:flutter/material.dart';
import 'package:lingrow/config/theme/extension/app_colors.dart';
import 'package:lingrow/config/theme/extension/app_theme_extension.dart';
import 'package:lingrow/config/theme/theme_getter.dart';

class OrContinueWith extends StatelessWidget {
  const OrContinueWith({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = context.theme;
    final AppColors appColors = theme.appColors;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Row(
        children: [
          Expanded(child: Divider(thickness: 0.5, color: appColors.surface)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text("or", style: theme.textTheme.bodyMedium),
          ),
          Expanded(child: Divider(thickness: 0.5, color: appColors.surface)),
        ],
      ),
    );
  }
}

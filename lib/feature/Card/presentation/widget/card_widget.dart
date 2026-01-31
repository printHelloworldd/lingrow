// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_flip_card/flipcard/gesture_flip_card.dart';
import 'package:flutter_flip_card/modal/flip_side.dart';
import 'package:lingrow/config/theme/extension/app_colors.dart';
import 'package:lingrow/config/theme/extension/app_theme_extension.dart';
import 'package:lingrow/config/theme/theme_getter.dart';
import 'package:lingrow/feature/Card/domain/entity/card_entity.dart';

class CardWidget extends StatelessWidget {
  final CardEntity card;

  const CardWidget({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    final AppColors appColors = context.theme.appColors;
    final TextTheme appTextTheme = context.theme.textTheme;

    return GestureFlipCard(
      animationDuration: const Duration(milliseconds: 300),
      axis: FlipAxis.vertical,
      enableController:
          false, // if [True] if you need flip the card using programmaticallyanimationDuration: const Duration(milliseconds: 300),
      // controller:cong // used to ccontrol the Gesture flip programmatically
      frontWidget: _buildCardSide(
        context,
        appColors,
        appTextTheme,
        Text(
          card.content,
          style: appTextTheme.headlineLarge?.copyWith(
            color: appColors.secondary,
          ),
        ),
      ),
      backWidget: _buildCardSide(
        context,
        appColors,
        appTextTheme,
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              card.translation,
              style: appTextTheme.headlineLarge?.copyWith(
                color: appColors.secondary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              card.example ?? "",
              style: appTextTheme.bodyLarge?.copyWith(
                color: appColors.secondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardSide(
    BuildContext context,
    AppColors appColors,
    TextTheme textTheme,
    Widget child,
  ) {
    return Container(
      height: MediaQuery.of(context).size.height / 2,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: appColors.primary,
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }
}

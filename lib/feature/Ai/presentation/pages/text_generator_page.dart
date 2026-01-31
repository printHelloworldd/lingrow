import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lingrow/config/theme/extension/app_colors.dart';
import 'package:lingrow/config/theme/extension/app_theme_extension.dart';
import 'package:lingrow/config/theme/theme_getter.dart';
import 'package:lingrow/core/domain/entity/language_entity.dart';
import 'package:lingrow/core/presentation/state/app_bloc.dart';
import 'package:lingrow/core/presentation/widgets/advanced_daily_limit_dialog.dart';
import 'package:lingrow/core/presentation/widgets/custom_text_button.dart';
import 'package:lingrow/core/presentation/widgets/daily_limit_dialog.dart';
import 'package:lingrow/feature/Ai/presentation/state/ai_bloc.dart';
import 'package:lingrow/feature/Ai/presentation/widgets/animated_markdown_text.dart';
import 'package:lingrow/feature/Card/domain/entity/card_entity.dart';
import 'package:selectable/selectable.dart';

class TextGeneratorPage extends StatelessWidget {
  TextGeneratorPage({super.key});

  final TextEditingController _promptController = TextEditingController();

  Future<void> _showDailyLimitAlert(
    BuildContext context,
    String message,
  ) async {
    await DailyLimitDialog.show(
      context,
      // message: message,
      // onUpgrade: () {
      //   Navigator.pushNamed(context, '/subscription');
      // },
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppColors appColors = context.theme.appColors;

    return Scaffold(
      // appBar: AppBar(
      //   leading: IconButton(
      //     onPressed: () {},
      //     icon: SvgPicture.asset("assets/icons/pixelart/svg/arrow-left.svg"),
      //   ),
      // ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: [
              BlocConsumer<AiBloc, AiState>(
                listener: (context, state) {
                  if (state is DailyLimitFailure) {
                    _showDailyLimitAlert(context, state.exception.toString());
                  }
                },
                builder: (context, state) {
                  String displayedText = context.read<AiBloc>().cachedText;

                  if (state is GeneratingText) {
                    displayedText = "Generating a story. Please wait...";
                  } else if (state is GeneratingTextFailure) {
                    displayedText = state.exception.toString();
                  } else if (state is TextGenerated) {
                    displayedText = state.text;
                  } else {
                    if (displayedText.isEmpty) {
                      displayedText = "Press Generate to create a story";
                    }
                  }
                  return _buildAnimatedText(context, displayedText);
                },
              ),
              SizedBox(height: 16),
              // CustomTextField(
              //   textEditingController: _promptController,
              //   hintText: "Write prompt or leave empty",
              // ),
              // SizedBox(height: 16),
              CustomTextButton(
                text: "Generate",
                onTap: () {
                  final List<CardEntity>? allCards = context
                      .read<AppBloc>()
                      .cards;
                  final LanguageEntity language = context
                      .read<AppBloc>()
                      .language!;

                  context.read<AiBloc>().add(
                    GenerateText(currentLanguage: language, allCards: allCards),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedText(BuildContext context, String text) {
    return SelectableMarkdownWithMenu(
      key: ValueKey(text),
      markdownData: text,
      onAddPressed: (text) {
        context.push("/card", extra: {"content": text});
      },
    );
  }
}

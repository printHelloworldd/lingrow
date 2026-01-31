import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lingrow/config/theme/extension/app_colors.dart';
import 'package:lingrow/config/theme/extension/app_theme_extension.dart';
import 'package:lingrow/config/theme/theme_getter.dart';
import 'package:lingrow/core/domain/entity/language_entity.dart';
import 'package:lingrow/core/presentation/state/app_bloc.dart';
import 'package:lingrow/core/presentation/widgets/custom_text_button.dart';
import 'package:lingrow/core/utils/message.dart';
import 'package:lingrow/core/utils/rep_calc.dart';
import 'package:lingrow/feature/Card/domain/entity/card_entity.dart';
import 'package:lingrow/feature/Card/presentation/state/card_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: BlocSelector<CardBloc, CardState, Map<String, List<CardEntity>>>(
            selector: (state) {
              if (state is CardsListUpdated) {
                return RepCalc.getCardsToRepeat(state.cards);
              }
              return RepCalc.getCardsToRepeat(
                context.read<AppBloc>().cards ?? [],
              );
            },
            builder: (context, cards) {
              final LanguageEntity? selectedLanguage = context
                  .read<AppBloc>()
                  .language;
              List<CardEntity> cardsToLearn = cards["studyCards"] ?? [];
              cardsToLearn = cardsToLearn
                  .where((card) => card.language == selectedLanguage)
                  .toList();

              return Column(
                children: [
                  _buildPanel("To learn", "studyCards"),
                  // _buildPanel("Learning", 44),
                  _buildPanel("Learnt", "archivedCards"),
                  Spacer(),
                  Column(
                    children: [
                      CustomTextButton(
                        text: "Start",
                        onTap: () {
                          if (cardsToLearn.length == 1) {
                            Message.showWarningMessage(
                              context,
                              "Add 1 more card to repeat them",
                            );
                          } else if (cardsToLearn.isEmpty) {
                            Message.showWarningMessage(
                              context,
                              "No cards to repeat. Add at least 2 new cards or just take a rest",
                            );
                          } else {
                            context.push(
                              "/practice",
                              extra: {"cards": cardsToLearn},
                            );
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      CustomTextButton(
                        text: "Add",
                        onTap: () {
                          context.push("/card");
                        },
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildPanel(String text, String key) {
    final AppColors appColors = context.theme.appColors;

    return BlocSelector<CardBloc, CardState, Map<String, List<CardEntity>>>(
      selector: (state) {
        if (state is CardsListUpdated) {
          return RepCalc.getCardsToRepeat(state.cards);
        }
        return RepCalc.getCardsToRepeat(context.read<AppBloc>().cards ?? []);
      },
      builder: (context, cardsMap) {
        final LanguageEntity? selectedLanguage = context
            .read<AppBloc>()
            .language;
        List<CardEntity> cards = cardsMap[key] ?? [];
        cards = cards
            .where((card) => card.language == selectedLanguage)
            .toList();

        return Container(
          margin: EdgeInsets.only(bottom: 12),
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: appColors.surface,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                text,
                style: TextStyle(
                  fontSize: 24,
                  color: appColors.secondary,
                  // fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                cards.length.toString(),
                style: TextStyle(
                  fontSize: 24,
                  color: appColors.secondary,
                  // fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

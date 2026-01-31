import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lingrow/config/theme/extension/app_colors.dart';
import 'package:lingrow/config/theme/extension/app_theme_extension.dart';
import 'package:lingrow/config/theme/theme_getter.dart';
import 'package:lingrow/core/domain/entity/language_entity.dart';
import 'package:lingrow/core/presentation/state/app_bloc.dart';
import 'package:lingrow/core/utils/message.dart';
import 'package:lingrow/feature/Card/domain/entity/card_entity.dart';
import 'package:lingrow/feature/Card/presentation/state/card_bloc.dart';

class LibraryPage extends StatelessWidget {
  LibraryPage({super.key});

  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<CardBloc, CardState>(
        listener: (context, state) {
          if (state is CardDeletionFailure) {
            Message.showErrorMessage(context, state.exception.toString());
          } else if (state is CardDeleted) {
            Message.showSuccessMessage(context, "Card's been deleted");
          }
        },
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                // SizedBox(height: 16),
                // CustomTextField(
                //   textEditingController: _searchController,
                //   hintText: "Search",
                // ),
                // SizedBox(height: 8),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     IconButton(
                //       onPressed: () {},
                //       icon: SvgPicture.asset(
                //         "assets/icons/pixelart/svg/sort.svg",
                //       ),
                //     ),
                //     IconButton(
                //       onPressed: () {},
                //       icon: SvgPicture.asset(
                //         "assets/icons/pixelart/svg/checklist.svg",
                //       ),
                //     ),
                //   ],
                // ),
                // SizedBox(height: 8),
                // // Divider(),
                // // SizedBox(height: 8),
                // // _buildSetList(context),
                // // SizedBox(height: 8),
                // Divider(),
                SizedBox(height: 8),
                _buildCardsList(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSetList(BuildContext context) {
    final AppColors appColors = context.theme.appColors;
    final TextTheme appTextTheme = context.theme.textTheme;

    return Expanded(
      child: Column(
        children: [
          Row(children: [Text("Sets", style: appTextTheme.headlineLarge)]),
          SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 2,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    // TODO: Give the value
                    context.push("/set", extra: null);
                  },
                  child: Container(
                    margin: EdgeInsets.only(right: 8),
                    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 8),
                    decoration: BoxDecoration(
                      color: appColors.background,
                      border: Border.all(color: appColors.surface),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text("Set 1", style: appTextTheme.bodyLarge),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardsList(BuildContext context) {
    final AppColors appColors = context.theme.appColors;
    // final List<CardEntity> cards = context.read<AppBloc>().cards ?? [];

    return Expanded(
      flex: 3,
      child: Column(
        children: [
          Row(
            children: [
              Text("All cards", style: context.theme.textTheme.headlineLarge),
            ],
          ),
          SizedBox(height: 8),
          Expanded(
            child: BlocSelector<CardBloc, CardState, List<CardEntity>>(
              selector: (state) {
                if (state is CardsListUpdated) {
                  return state.cards;
                }
                return context.read<AppBloc>().cards ?? [];
              },
              builder: (context, cards) {
                final LanguageEntity? selectedLanguage = context
                    .read<AppBloc>()
                    .language;

                final sortedCards = cards
                    .where((card) => card.language == selectedLanguage)
                    .toList();

                if (sortedCards.isEmpty) {
                  return Center(child: Text("No cards"));
                } else {
                  return ListView.builder(
                    itemCount: sortedCards.length,
                    itemBuilder: (context, index) {
                      final CardEntity card = sortedCards[index];

                      return GestureDetector(
                        onTap: () {
                          context.push("/card", extra: {"card": card});
                        },
                        child: Container(
                          margin: EdgeInsets.only(bottom: 8),
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: appColors.surface,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                card.content,
                                style: TextStyle(
                                  fontSize: 18,
                                  color: appColors.secondary,
                                  // fontWeight: FontWeight.bold,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  Message.showAlertDialog(
                                    context,
                                    "Delete card",
                                    "Are you sure you want to delete this card?",
                                    [
                                      TextButton(
                                        onPressed: () {
                                          context.pop();
                                        },
                                        child: Text("Cancel"),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          if (card.id != null) {
                                            context.read<CardBloc>().add(
                                              DeleteCard(
                                                cardId: card.id!,
                                                cards: cards,
                                              ),
                                            );
                                          }

                                          context.pop();
                                        },
                                        child: Text("Delete"),
                                      ),
                                    ],
                                  );
                                },
                                icon: SvgPicture.asset(
                                  "assets/icons/pixelart/svg/trash.svg",
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

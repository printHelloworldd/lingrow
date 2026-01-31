// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import 'package:lingrow/config/font/custom_fonts.dart';
import 'package:lingrow/config/theme/extension/app_colors.dart';
import 'package:lingrow/config/theme/extension/app_theme_extension.dart';
import 'package:lingrow/config/theme/theme_getter.dart';
import 'package:lingrow/core/presentation/state/app_bloc.dart';
import 'package:lingrow/core/presentation/widgets/custom_text_button.dart';
import 'package:lingrow/core/utils/message.dart';
import 'package:lingrow/feature/Card/domain/entity/card_entity.dart';
import 'package:lingrow/feature/Card/domain/entity/set_entity.dart';

class SetPage extends StatefulWidget {
  final SetEntity? set;

  const SetPage({super.key, required this.set});

  @override
  State<SetPage> createState() => _SetPageState();
}

class _SetPageState extends State<SetPage> {
  late List<CardEntity> cards;

  @override
  void initState() {
    super.initState();

    if (widget.set != null) {
      cards = (context.read<AppBloc>().cards ?? [])
          .where((card) => widget.set!.cards.contains(card.id))
          .toList();
    } else {
      cards = [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            }
          },
          icon: SvgPicture.asset("assets/icons/pixelart/svg/arrow-left.svg"),
        ),
        title: Text(
          widget.set?.name ?? "Set name",
          style: CustomFonts.doto(color: Colors.black),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: [
              _buildCardList(context),
              SizedBox(height: 16),
              CustomTextButton(
                text: "Practice",
                onTap: () {
                  context.go("/practice", extra: {"cards": cards});
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCardList(BuildContext context) {
    final AppColors appColors = context.theme.appColors;

    return Expanded(
      // flex: 3,
      child: ListView.builder(
        itemCount: cards.length,
        itemBuilder: (context, index) {
          final CardEntity card = cards[index];

          return GestureDetector(
            onTap: () {
              context.push("/card", extra: {"card": card});
            },
            child: Container(
              margin: EdgeInsets.only(bottom: 8),
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: appColors.surface,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    card.content,
                    style: CustomFonts.doto(
                      fontSize: 18,
                      color: appColors.secondary,
                      // fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Message.showAlertDialog(
                        context,
                        "Remove card",
                        "Are you sure you want to remove this card from the set?",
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
                                // TODO: Call remove method
                              }
                            },
                            child: Text("Remove"),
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
      ),
    );
  }
}

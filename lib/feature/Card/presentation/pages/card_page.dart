// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import 'package:lingrow/config/theme/extension/app_colors.dart';
import 'package:lingrow/config/theme/extension/app_theme_extension.dart';
import 'package:lingrow/config/theme/theme_getter.dart';
import 'package:lingrow/core/presentation/state/app_bloc.dart';
import 'package:lingrow/core/presentation/widgets/custom_text_button.dart';
import 'package:lingrow/core/presentation/widgets/custom_text_field.dart';
import 'package:lingrow/core/utils/message.dart';
import 'package:lingrow/feature/Card/domain/entity/card_entity.dart';
import 'package:lingrow/feature/Card/domain/entity/set_entity.dart';
import 'package:lingrow/feature/Card/presentation/state/card_bloc.dart';

class CardPage extends StatefulWidget {
  final CardEntity? card;
  final String? cardContent;

  const CardPage({super.key, this.card, this.cardContent});

  @override
  State<CardPage> createState() => _CardPageState();
}

class _CardPageState extends State<CardPage> {
  final TextEditingController _studiedLanguageController =
      TextEditingController();

  final TextEditingController _nativeLanguageController =
      TextEditingController();

  final TextEditingController _exampleController = TextEditingController();

  final TextEditingController _setNameController = TextEditingController();

  CardEntity? get card => widget.card;
  String? get content => widget.cardContent;

  late String foreignLanguage;
  late List<SetEntity> sets;

  @override
  void initState() {
    super.initState();
    if (card != null) {
      _studiedLanguageController.text = card?.content ?? "";
      _nativeLanguageController.text = card?.translation ?? "";
      _exampleController.text = card?.example ?? "";
    }

    if (content != null) {
      _studiedLanguageController.text = content ?? "";
    }

    foreignLanguage =
        context.read<AppBloc>().language?.name ?? "Foreign language";

    sets =
        context.read<AppBloc>().sets ??
        [SetEntity(name: "Shopping", cards: [], language: "English")];
  }

  // void _onFolderPressed(BuildContext context) {
  //   showMaterialModalBottomSheet(
  //     context: context,
  //     builder: (context) => Container(
  //       padding: EdgeInsets.symmetric(horizontal: 10, vertical: 16),
  //       height: MediaQuery.of(context).size.height / 2,
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Text(
  //             "Sort the card into",
  //             style: CustomFonts.doto(
  //               fontSize: 24,
  //               fontWeight: FontWeight.bold,
  //             ),
  //           ),

  //           _buildSetSelection(),

  //           CustomTextButton(
  //             text: "Create a Set of cards",
  //             onTap: () {
  //               showDialog(
  //                 context: context,
  //                 builder: (context) {
  //                   String? selectedValue; // локальная переменная для выбора

  //                   return StatefulBuilder(
  //                     // чтобы внутри диалога можно было setState
  //                     builder: (context, setState) {
  //                       return AlertDialog(
  //                         title: const Text("Create a Set of cards"),
  //                         content: CustomTextField(
  //                           textEditingController: _setNameController,
  //                           hintText: "Set name",
  //                         ),
  //                         actionsAlignment: MainAxisAlignment.spaceEvenly,
  //                         actions: [
  //                           TextButton(
  //                             onPressed: () => context.pop(context),
  //                             child: const Text("Cancel"),
  //                           ),
  //                           TextButton(
  //                             onPressed: () {
  //                               if (_setNameController.text.isNotEmpty) {
  //                                 context.read<CardBloc>().add(
  //                                   SaveSet(
  //                                     setName: _setNameController.text,
  //                                     language: foreignLanguage,
  //                                     cards: [...card.id],
  //                                   ),
  //                                 );
  //                                 context.pop(context);
  //                               } else {
  //                                 Message.showWarningMessage(
  //                                   context,
  //                                   "Set name cannot be empty",
  //                                 );
  //                               }
  //                             },
  //                             child: const Text("OK"),
  //                           ),
  //                         ],
  //                       );
  //                     },
  //                   );
  //                 },
  //               ).then((result) {
  //                 if (result != null) {
  //                   print('User selected: $result');
  //                   // здесь можешь вызвать свой BLoC event или setState
  //                 }
  //               });
  //             },
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    final AppColors appColors = context.theme.appColors;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            }
          },
          icon: SvgPicture.asset(
            "assets/icons/pixelart/svg/arrow-left.svg",
            color: appColors.primary,
          ),
        ),
      ),
      body: BlocListener<CardBloc, CardState>(
        listener: (context, state) {
          if (state is CardSaved) {
            Message.showSuccessMessage(context, "Card's been saved");
          } else if (state is CardSavingFailure) {
            Message.showErrorMessage(context, state.exception.toString());
          }
        },
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    // _buildFolderButton(),
                    // SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            textEditingController: _studiedLanguageController,
                            hintText: foreignLanguage,
                          ),
                        ),
                        // SizedBox(width: 8),
                        // IconButton(
                        //   onPressed: () {},
                        //   icon: Image.asset(
                        //     "assets/icons/pixelart/translate.jpg",
                        //     height: 24,
                        //     width: 24,
                        //   ),
                        // ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            textEditingController: _nativeLanguageController,
                            hintText: "Native language",
                          ),
                        ),
                        // SizedBox(width: 8),
                        // IconButton(
                        //   onPressed: () {},
                        //   icon: Image.asset(
                        //     "assets/icons/pixelart/translate.jpg",
                        //     height: 24,
                        //     width: 24,
                        //   ),
                        // ),
                      ],
                    ),
                    SizedBox(height: 16),
                    CustomTextField(
                      textEditingController: _exampleController,
                      hintText: "Usage example (In foreign language)",
                    ),
                    // SizedBox(height: 16),
                    // TextButton(
                    //   onPressed: () {},
                    //   child: Text("Generate usage example"),
                    // ),
                  ],
                ),
                CustomTextButton(
                  text: "Save",
                  onTap: () {
                    context.read<CardBloc>().add(
                      SaveCard(
                        cardId: card?.id,
                        content: _studiedLanguageController.text,
                        translation: _nativeLanguageController.text,
                        example: _exampleController.text,
                        language: context.read<AppBloc>().language!,
                        cards:
                            context.read<CardBloc>().cards ??
                            context.read<AppBloc>().cards ??
                            [],
                      ),
                    );

                    context.pop();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFolderButton() {
    final AppColors appColors = context.theme.appColors;

    return Row(
      children: [
        GestureDetector(
          onTap: () {
            // _onFolderPressed(context);
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: appColors.surfaceHighlight,
              borderRadius: BorderRadius.circular(8),
            ),
            child: SvgPicture.asset("assets/icons/pixelart/svg/folder.svg"),
          ),
        ),
      ],
    );
  }

  Widget _buildSetSelection() {
    return Expanded(
      child: ListView.builder(
        itemCount: sets.length,
        itemBuilder: (context, index) {
          final SetEntity set = sets[index];

          return CheckboxMenuButton(
            value: set.cards.contains(card?.id),
            onChanged: (newValue) {
              // context.read<AppBloc>().language = language;

              // setState(() {
              //   selectedLanguage = language;
              // });
            },
            child: Text(set.name),
          );
        },
      ),
    );
  }
}

// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import 'package:lingrow/config/theme/extension/app_colors.dart';
import 'package:lingrow/config/theme/extension/app_theme_extension.dart';
import 'package:lingrow/config/theme/theme_getter.dart';
import 'package:lingrow/core/domain/entity/language_entity.dart';
import 'package:lingrow/core/domain/entity/language_level.dart';
import 'package:lingrow/core/domain/entity/user_entity.dart';
import 'package:lingrow/core/presentation/state/app_bloc.dart';
import 'package:lingrow/core/presentation/widgets/custom_text_button.dart';
import 'package:lingrow/core/utils/message.dart';
import 'package:lingrow/feature/Auth/presentation/bloc/auth/auth_bloc.dart';

class LanguagePage extends StatefulWidget {
  final LanguageEntity? language;

  const LanguagePage({super.key, this.language});

  @override
  State<LanguagePage> createState() => _LanguagePageState();
}

class _LanguagePageState extends State<LanguagePage> {
  final List<String> levels = LanguageLevel.values
      .map((lvl) => lvl.label)
      .toList();

  LanguageEntity? _selectedLanguage;
  LanguageLevel? _selectedLevel;

  @override
  void initState() {
    super.initState();
    if (widget.language != null) {
      _selectedLanguage = widget.language;
      _selectedLevel = widget.language!.level;
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppColors appColors = context.theme.appColors;

    return Scaffold(
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is UpdatedUser) {
            context.read<AppBloc>().user = state.updatedUser;
            context.go("/home");
          } else if (state is UpdatingUserFailure) {
            Message.showErrorMessage(
              context,
              "Failed to add new language. Try again later or contact the support",
            );
          }
        },
        builder: (context, state) {
          if (state is UpdatingUser) {
            return Container(
              color: appColors.primary.withOpacity(0.5),
              child: Center(child: CircularProgressIndicator()),
            );
          }

          return SafeArea(
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      _buildDropdown(
                        searchHintText: "Search language...",
                        hintText: widget.language == null
                            ? "Please select a language"
                            : widget.language!.name,
                        items:
                            context
                                .read<AppBloc>()
                                .languages
                                ?.map((lang) => lang.name)
                                .toList() ??
                            [],
                        showSearchBox: true,
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              if (_selectedLanguage == null) {
                                _selectedLanguage = LanguageEntity(
                                  name: value,
                                  level: LanguageLevel.a1,
                                );
                              } else {
                                _selectedLanguage = _selectedLanguage!.copyWith(
                                  name: value,
                                );
                              }
                            });
                          }
                        },
                        enabled: widget.language != null ? false : true,
                      ),

                      SizedBox(height: 16),

                      _buildDropdown(
                        items: levels,
                        showSearchBox: false,
                        hintText: widget.language == null
                            ? "Please select your level"
                            : widget.language!.level.label,
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              _selectedLevel = LanguageLevelX.fromLabel(value);
                            });
                          }
                        },
                        enabled: true,
                      ),
                    ],
                  ),

                  Column(
                    children: [
                      CustomTextButton(
                        text: "Continue",
                        onTap: () {
                          if (_selectedLanguage != null &&
                              _selectedLevel != null) {
                            final UserEntity user = context
                                .read<AppBloc>()
                                .user!;
                            context.read<AuthBloc>().add(
                              UpdateUser(
                                user: user,
                                language: _selectedLanguage!.name,
                                languageLevel: _selectedLevel!.label,
                              ),
                            );
                          }
                        },
                      ),

                      SizedBox(height: 16),

                      if (widget.language != null || context.canPop())
                        CustomTextButton(
                          text: "Cancel",
                          onTap: () {
                            context.pop();
                          },
                        ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDropdown({
    required List<String> items,
    required bool showSearchBox,
    String? searchHintText,
    required String hintText,
    required Function(String?) onChanged,
    required bool enabled,
  }) {
    // TODO: Move the theme to a separate extension
    return DropdownSearch<String>(
      enabled: enabled,
      onChanged: (value) => onChanged(value),
      items: (filter, infiniteScrollProps) => items,
      suffixProps: DropdownSuffixProps(
        dropdownButtonProps: DropdownButtonProps(
          iconClosed: SvgPicture.asset(
            "assets/icons/pixelart/svg/arrow-down-box.svg",
          ),
          iconOpened: SvgPicture.asset(
            "assets/icons/pixelart/svg/arrow-up-box.svg",
          ),
        ),
      ),
      decoratorProps: DropDownDecoratorProps(
        // baseStyle: CustomFonts.doto(),
        textAlign: TextAlign.center,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 20),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.circular(12),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.circular(12),
          ),
          hintText: hintText,
          // hintStyle: TextStyle(
          //   fontWeight: FontWeight.bold,
          //   fontSize: 18,
          //   color: Colors.grey,
          // ),
        ),
      ),
      popupProps: PopupProps.menu(
        showSearchBox: showSearchBox,
        searchFieldProps: TextFieldProps(
          decoration: InputDecoration(
            hintText: searchHintText,
            prefixIcon: SvgPicture.asset(
              "assets/icons/pixelart/svg/search.svg",
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        itemBuilder: (context, item, isDisabled, isSelected) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            child: Text(
              item,
              // style: CustomFonts.doto(
              //   fontWeight: FontWeight.bold,
              //   fontSize: 18,
              // ),
              textAlign: TextAlign.center,
            ),
          );
        },
        constraints: BoxConstraints(maxHeight: 320),
        menuProps: MenuProps(
          margin: EdgeInsets.only(top: 12),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
        ),
      ),
    );
  }
}

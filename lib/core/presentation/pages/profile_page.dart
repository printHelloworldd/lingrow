import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lingrow/config/font/app_font.dart';
import 'package:lingrow/config/theme/app_theme.dart';
import 'package:lingrow/config/theme/cubit/theme_cubit.dart';
import 'package:lingrow/config/theme/extension/app_colors.dart';
import 'package:lingrow/config/theme/extension/app_theme_extension.dart';
import 'package:lingrow/config/theme/theme_getter.dart';
import 'package:lingrow/core/domain/entity/language_entity.dart';
import 'package:lingrow/core/domain/entity/language_level.dart';
import 'package:lingrow/core/presentation/state/app_bloc.dart';
import 'package:lingrow/core/presentation/widgets/custom_text_button.dart';
import 'package:lingrow/core/utils/message.dart';
import 'package:lingrow/feature/Auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late List<LanguageEntity> userLanguages;

  @override
  void initState() {
    super.initState();
    userLanguages = context.read<AppBloc>().user?.languages ?? [];
  }

  @override
  Widget build(BuildContext context) {
    final AppColors appColors = context.theme.appColors;
    final TextTheme appTextTheme = context.theme.textTheme;

    return Scaffold(
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is SigningOutFailure) {
            Message.showErrorMessage(context, state.exception.toString());
          }
        },
        builder: (context, state) {
          final bool isLoading = state is SigningOut;

          return BlocSelector<AppBloc, AppState, LanguageEntity?>(
            selector: (state) {
              if (state is LanguageSet) {
                return state.language;
              }
              if (state is StartedApp) {
                return context.read<AppBloc>().language;
              }
              return null;
            },
            builder: (context, selectedLanguage) {
              return Stack(
                children: [
                  SafeArea(
                    child: Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
                      child: Column(
                        children: [
                          SizedBox(height: 32),
                          Row(
                            children: [
                              // CircleAvatar(
                              //   foregroundImage: NetworkImage(
                              //     "https://i.pinimg.com/1200x/bd/5e/2a/bd5e2ac86cf1eeef2154e3fcb86532e1.jpg",
                              //   ),
                              //   radius: 32,
                              // ),
                              // SizedBox(width: 16),
                              Text(
                                context.read<AppBloc>().user?.email ??
                                    "Failed to display email",
                              ),
                            ],
                          ),
                          SizedBox(height: 32),
                          Divider(),
                          SizedBox(height: 32),
                          Column(
                            children: [
                              MenuItemButton(
                                onPressed: () {
                                  showMaterialModalBottomSheet(
                                    backgroundColor: Colors.transparent,
                                    context: context,
                                    builder: (context) => StatefulBuilder(
                                      builder: (context, asyncSnapshot) {
                                        return Container(
                                          decoration: BoxDecoration(
                                            color: appColors.secondary,
                                            border: Border.all(
                                              color: appColors.primary,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                          height:
                                              MediaQuery.of(
                                                context,
                                              ).size.height /
                                              2,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 10,
                                                    ),
                                                child: Text(
                                                  "Choose language to learn",
                                                  style: TextStyle(
                                                    fontSize: 24,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                              _buildLanguageSelection(context),

                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 10,
                                                    ),
                                                child: CustomTextButton(
                                                  text: "Add",
                                                  onTap: () {
                                                    context.push("/language");
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  );
                                },
                                leadingIcon: SvgPicture.asset(
                                  "assets/icons/pixelart/svg/flag.svg",
                                  color: appColors.primary,
                                ),
                                style: ButtonStyle(),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("Language - "),
                                    // SizedBox(width: 8),
                                    Text(
                                      selectedLanguage?.name ??
                                          "Failed to load selected language",
                                    ),
                                  ],
                                ),
                              ),
                              MenuItemButton(
                                onPressed: () {
                                  showMaterialModalBottomSheet(
                                    backgroundColor: Colors.transparent,
                                    context: context,
                                    builder: (context) =>
                                        _buildThemeBottomSheet(context),
                                  );
                                },
                                leadingIcon: SvgPicture.asset(
                                  "assets/icons/pixelart/svg/fill-half.svg",
                                  color: appColors.primary,
                                ),
                                style: ButtonStyle(),
                                child: Text("App theme"),
                              ),
                              MenuItemButton(
                                onPressed: () {
                                  showMaterialModalBottomSheet(
                                    backgroundColor: Colors.transparent,
                                    context: context,
                                    builder: (context) =>
                                        _buildFontBottomSheet(context),
                                  );
                                },
                                leadingIcon: SvgPicture.asset(
                                  "assets/icons/pixelart/svg/script-text.svg",
                                  color: appColors.primary,
                                ),
                                child: Text("App font"),
                              ),
                              // MenuItemButton(
                              //   onPressed: () async {
                              //     showMaterialModalBottomSheet(
                              //       expand: true,
                              //       backgroundColor: Colors.transparent,
                              //       context: context,
                              //       builder: (context) =>
                              //           _buildSubscriptionBottomSheet(context),
                              //     );
                              //   },
                              //   leadingIcon: SvgPicture.asset(
                              //     "assets/icons/pixelart/svg/reciept-alt.svg",
                              //     // "assets/icons/pixelart/svg/zap.svg",
                              //     // "assets/icons/pixelart/svg/credit-card.svg",
                              //     color: appColors.primary,
                              //   ),
                              //   style: ButtonStyle(),
                              //   child: Text("Subscription"),
                              // ),
                            ],
                          ),
                          Spacer(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  context.push(
                                    "/legal",
                                    extra: {"fileName": "privacy_policy"},
                                  );
                                },
                                child: Text(
                                  "Privacy Policy",
                                  style: appTextTheme.bodyMedium,
                                ),
                              ),
                              SizedBox(width: 8),
                              Text("|"),
                              SizedBox(width: 8),
                              GestureDetector(
                                onTap: () {
                                  context.push(
                                    "/legal",
                                    extra: {"fileName": "terms_conditions"},
                                  );
                                },
                                child: Text(
                                  "Terms & Conditions",
                                  style: appTextTheme.bodyMedium,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 32),
                          CustomTextButton(
                            text: "Sign out",
                            onTap: () {
                              Message.showAlertDialog(
                                context,
                                "Sign out",
                                "Are you sure you want to sign out",
                                [
                                  TextButton(
                                    onPressed: () {
                                      context.pop();
                                    },
                                    child: Text("Cancel"),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      context.read<AuthBloc>().add(
                                        SignOutEvent(),
                                      );
                                    },
                                    child: Text("Sign out"),
                                  ),
                                ],
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (isLoading)
                    Container(
                      color: appColors.primary.withOpacity(0.5),
                      child: Center(
                        child: CircularProgressIndicator(),
                        // child: Lottie.asset(
                        //   "assets/animation/loading.json",
                        //   width: 150,
                        //   height: 150,
                        // ),
                      ),
                    ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildLanguageSelection(BuildContext context) {
    final AppColors appColors = context.theme.appColors;

    return Expanded(
      child: ListView.builder(
        itemCount: userLanguages.length,
        itemBuilder: (context, index) {
          final LanguageEntity language = userLanguages[index];

          return BlocSelector<AppBloc, AppState, LanguageEntity?>(
            selector: (state) {
              if (state is LanguageSet) {
                return state.language;
              }
              if (state is StartedApp) {
                return context.read<AppBloc>().language;
              }
              return null;
            },
            builder: (context, selectedLanguage) {
              return CheckboxMenuButton(
                value: language == selectedLanguage,
                onChanged: (newValue) {
                  context.read<AppBloc>().add(SetLanguage(language: language));
                },
                trailingIcon: GestureDetector(
                  onTap: () {
                    context.push("/language", extra: {"language": language});
                  },
                  child: SvgPicture.asset(
                    "assets/icons/pixelart/svg/edit.svg",
                    color: appColors.primary,
                  ),
                ),
                child: Text("${language.name} ${language.level.label}"),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildThemeBottomSheet(BuildContext context) {
    final AppColors appColors = context.theme.appColors;
    final TextTheme appTextTheme = context.theme.textTheme;
    final themeCubit = context.read<ThemeCubit>();
    final currentTheme = themeCubit.theme;

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: appColors.primary),
        borderRadius: BorderRadius.circular(12),
        color: appColors.secondary,
        boxShadow: [
          BoxShadow(
            color: appColors.primary.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 8,
          ),
        ],
      ),
      height: MediaQuery.of(context).size.height / 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Theme", style: appTextTheme.headlineMedium),
            SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 2.5,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: AppTheme.values.length,
                itemBuilder: (context, index) {
                  final theme = AppTheme.values[index];
                  final isSelected = theme == currentTheme;

                  return _ThemeCard(
                    theme: theme,
                    isSelected: isSelected,
                    onTap: () => themeCubit.setTheme(theme),
                    appColors: appColors,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFontBottomSheet(BuildContext context) {
    final AppColors appColors = context.theme.appColors;
    final TextTheme appTextTheme = context.theme.textTheme;

    final themeCubit = context.read<ThemeCubit>();
    final currentFont = themeCubit.font;

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: appColors.primary),
        borderRadius: BorderRadius.circular(12),
        color: appColors.secondary,
        boxShadow: [
          BoxShadow(
            color: appColors.primary.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 8,
          ),
        ],
      ),
      height: MediaQuery.of(context).size.height / 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Font", style: appTextTheme.headlineMedium),

            SizedBox(height: 8),

            Column(
              children: [
                ListTile(
                  onTap: () {
                    themeCubit.setFont(AppFont.doto);
                  },
                  title: Text(
                    "Doto",
                    style: TextStyle(fontFamily: "Doto", color: appColors.text),
                  ),
                  leading: Radio<AppFont>(
                    value: AppFont.doto,
                    activeColor: appColors.primary,
                    groupValue: currentFont,
                    onChanged: (AppFont? value) {
                      if (value != null) {
                        themeCubit.setFont(value);
                      }
                    },
                  ),
                ),
                ListTile(
                  onTap: () {
                    themeCubit.setFont(AppFont.pixelifySans);
                  },
                  title: Text(
                    "Pixelify Sans",
                    style: TextStyle(
                      fontFamily: "Pixelify Sans",
                      color: appColors.text,
                    ),
                  ),
                  leading: Radio<AppFont>(
                    value: AppFont.pixelifySans,
                    activeColor: appColors.primary,
                    groupValue: currentFont,
                    onChanged: (AppFont? value) {
                      if (value != null) {
                        themeCubit.setFont(value);
                      }
                    },
                  ),
                ),
                ListTile(
                  onTap: () {
                    themeCubit.setFont(AppFont.jersey10);
                  },
                  title: Text(
                    "Jersey 10",
                    style: TextStyle(
                      fontFamily: "Jersey 10",
                      color: appColors.text,
                    ),
                  ),
                  leading: Radio<AppFont>(
                    value: AppFont.jersey10,
                    activeColor: appColors.primary,
                    groupValue: currentFont,
                    onChanged: (AppFont? value) {
                      if (value != null) {
                        themeCubit.setFont(value);
                      }
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubscriptionBottomSheet(BuildContext context) {
    final AppColors appColors = context.theme.appColors;
    final TextTheme appTextTheme = context.theme.textTheme;

    bool monthly = true;

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: appColors.primary),
        borderRadius: BorderRadius.circular(12),
        color: appColors.secondary,
        boxShadow: [
          BoxShadow(
            color: appColors.primary.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 8,
          ),
        ],
      ),
      height: MediaQuery.of(context).size.height / 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 8),

            Row(
              children: [
                IconButton(
                  onPressed: () {
                    if (context.canPop()) {
                      context.pop();
                    }
                  },
                  icon: SvgPicture.asset(
                    "assets/icons/pixelart/svg/close.svg",
                    color: appColors.primary,
                  ),
                ),
              ],
            ),

            SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Unclock Unlimited Access",
                style: appTextTheme.headlineLarge,
                textAlign: TextAlign.center,
              ),
            ),

            SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: appColors.secondary,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: appColors.primary.withOpacity(0.15),
                    blurRadius: 6,
                    offset: const Offset(2, 3),
                  ),
                ],
              ),
              child: ToggleButtons(
                borderRadius: BorderRadius.circular(8),
                constraints: const BoxConstraints(minWidth: 80, minHeight: 40),
                isSelected: [monthly, !monthly],
                onPressed: (index) {
                  setState(() {
                    if (index == 0) {
                      monthly = true;
                    } else {
                      monthly = false;
                    }
                  });
                },
                color: appColors.text,
                selectedColor: appColors.secondary,

                fillColor: appColors.surfaceHighlight,
                focusColor: appColors.surfaceHighlight,
                splashColor: appColors.surfaceHighlight.withOpacity(0.3),

                borderColor: appColors.primary,
                selectedBorderColor: appColors.primary,
                borderWidth: 2,

                children: const [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Column(
                      children: [Text('Monthly'), Text('10 USD / month')],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Column(
                      children: [
                        Text('Yearly'),
                        Text("8.33 USD / month"),
                        Text("124 USD"),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 32),

            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: SizedBox(
                    width: 300,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(child: Text("Unlimited story generation")),
                        SvgPicture.asset(
                          "assets/icons/pixelart/svg/check.svg",
                          color: appColors.primary,
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: SizedBox(
                    width: 300,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(child: Text("More color themes and fonts")),
                        SvgPicture.asset(
                          "assets/icons/pixelart/svg/check.svg",
                          color: appColors.primary,
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: SizedBox(
                    width: 300,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(child: Text("Ad free")),
                        SvgPicture.asset(
                          "assets/icons/pixelart/svg/check.svg",
                          color: appColors.primary,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            Spacer(),

            Text(
              "Subscription can be cancelled anytime after purchase and you still get your unlimited period.",
              style: appTextTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _ThemeCard extends StatelessWidget {
  final AppTheme theme;
  final bool isSelected;
  final VoidCallback onTap;
  final AppColors appColors;

  const _ThemeCard({
    required this.theme,
    required this.isSelected,
    required this.onTap,
    required this.appColors,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: isSelected ? appColors.surfaceHighlight : appColors.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected
                ? appColors.primary
                : appColors.primary.withOpacity(0.3),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Center(
          child: Text(
            AppThemeX.getThemeLabel(theme),
            style: TextStyle(
              color: isSelected ? appColors.hint : appColors.text,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}

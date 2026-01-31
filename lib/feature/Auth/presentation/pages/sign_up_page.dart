import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lingrow/config/theme/extension/app_colors.dart';
import 'package:lingrow/config/theme/extension/app_theme_extension.dart';
import 'package:lingrow/config/theme/theme_getter.dart';
import 'package:lingrow/core/presentation/widgets/custom_text_button.dart';
import 'package:lingrow/core/presentation/widgets/custom_text_field.dart';
import 'package:lingrow/core/utils/message.dart';
import 'package:lingrow/feature/Auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:lingrow/feature/Auth/presentation/widgets/o_auth_panel.dart';
import 'package:lingrow/feature/Auth/presentation/widgets/or_continue_with.dart';

class SignUpPage extends StatelessWidget {
  SignUpPage({super.key});

  // final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final Completer completer = Completer<void>();

  @override
  Widget build(BuildContext context) {
    final TextTheme appTextTheme = context.theme.textTheme;
    final AppColors appColors = context.theme.appColors;

    return Scaffold(
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) async {
          if (state is Authenticated) {
            context.read<AuthBloc>().add(
              CreateUser(id: state.userId, email: state.userEmail),
            );
          } else if (state is AuthenticatingFailure) {
            Message.showErrorMessage(context, state.exception.toString());
          } else if (state is CreatedUser) {
            context.go("/splash", extra: {"id": state.id});
          }
        },
        builder: (context, state) {
          final bool isLoading = state is Authenticating;

          return Stack(
            children: [
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Column(
                        children: [
                          Text("Welcome", style: appTextTheme.displayLarge),
                          RichText(
                            text: TextSpan(
                              text: "Already have an account? ",
                              style: appTextTheme.bodyLarge,
                              children: [
                                TextSpan(
                                  text: "Sign in",
                                  style: TextStyle(
                                    color: appColors.text,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      context.go('/signin');
                                    },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          // CustomTextField(
                          //   hintText: "Username",
                          //   textEditingController: _usernameController,
                          // ),
                          // SizedBox(height: 16),
                          CustomTextField(
                            hintText: "Email",
                            textEditingController: _emailController,
                          ),
                          SizedBox(height: 16),
                          CustomTextField(
                            hintText: "Password",
                            maxLines: 1,
                            textEditingController: _passwordController,
                            obscureText: true,
                          ),
                        ],
                      ),
                      CustomTextButton(
                        text: "Sign Up",
                        onTap: () {
                          context.read<AuthBloc>().add(
                            SignUp(
                              email: _emailController.text,
                              password: _passwordController.text,
                              completer: completer,
                            ),
                          );
                        },
                      ),
                      Column(
                        children: [
                          OrContinueWith(),
                          SizedBox(height: 24),
                          OAuthPanel(),
                        ],
                      ),
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          text: "By continuing you agree to ",
                          style: appTextTheme.bodyMedium?.copyWith(
                            color: appColors.surface,
                          ),
                          children: [
                            TextSpan(
                              text: "Privacy Policy",
                              style: appTextTheme.bodyMedium?.copyWith(
                                color: appColors.primary,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  context.push(
                                    "/legal",
                                    extra: {"fileName": "privacy_policy"},
                                  );
                                },
                            ),
                            TextSpan(text: " and "),
                            TextSpan(
                              text: "Terms & Conditions",
                              style: appTextTheme.bodyMedium?.copyWith(
                                color: appColors.primary,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  context.push(
                                    "/legal",
                                    extra: {"fileName": "terms_conditions"},
                                  );
                                },
                            ),
                          ],
                        ),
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
      ),
    );
  }
}

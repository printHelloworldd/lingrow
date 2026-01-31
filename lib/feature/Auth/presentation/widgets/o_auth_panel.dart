import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lingrow/feature/Auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:lingrow/feature/Auth/presentation/widgets/o_auth_button.dart';

class OAuthPanel extends StatelessWidget {
  const OAuthPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // google button
        OAuthButton(
          onTap: () {
            context.read<AuthBloc>().add(SignInViaGoogle());
          },
          child: Image.asset(
            "assets/icons/pixelart-app-icons/Small (24x24) PNG/Google.png",
            height: 40,
            width: 40,
          ),
        ),

        // const SizedBox(width: 25),

        // // facebook button
        // OAuthButton(
        //   onTap: () {},
        //   iconPath: "assets/logo-icons/facebook.png",
        // ),

        // const SizedBox(width: 25),

        // // apple button
        // OAuthButton(
        //   onTap: () {},
        //   iconPath: "assets/logo-icons/apple-logo.png",
        // ),
      ],
    );
  }
}

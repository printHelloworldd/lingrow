// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:lingrow/core/presentation/state/app_bloc.dart';
import 'package:lingrow/core/utils/message.dart';

class SplashPage extends StatefulWidget {
  final String? userId;

  const SplashPage({super.key, required this.userId});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    String? userId = widget.userId;
    userId ??= FirebaseAuth.instance.currentUser!.uid;

    context.read<AppBloc>().add(StartApp(userId: userId));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AppBloc, AppState>(
      listener: (context, state) {
        if (state is StartedApp) {
          if (state.user.languages.isEmpty) {
            context.go("/language");
          } else {
            context.go("/home");
          }
        } else if (state is StartingAppFailure) {
          Message.showErrorMessage(context, state.exception.toString());
        }
      },
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                BlocBuilder<AppBloc, AppState>(
                  builder: (context, state) {
                    if (state is GettingUser) {
                      return Text("Loading your profile data");
                    } else if (state is GettingCards) {
                      return Text("Loading your cards");
                    } else if (state is GettingLanguages) {
                      return Text("Loading languages");
                    } else if (state is StartingAppFailure) {
                      return Text(state.exception.toString());
                    } else {
                      return Container();
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

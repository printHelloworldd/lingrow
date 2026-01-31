// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:go_router/go_router.dart';

import 'package:lingrow/config/animation/extension/slide_in_transition.dart';
import 'package:lingrow/config/theme/cubit/theme_cubit.dart';
import 'package:lingrow/core/domain/entity/language_entity.dart';
import 'package:lingrow/core/presentation/pages/language_page.dart';
import 'package:lingrow/core/presentation/pages/legal_page.dart';
import 'package:lingrow/core/presentation/pages/profile_page.dart';
import 'package:lingrow/core/presentation/pages/splash_page.dart';
import 'package:lingrow/core/presentation/state/app_bloc.dart';
import 'package:lingrow/core/presentation/widgets/bottom_nav_bar.dart';
import 'package:lingrow/feature/Ai/presentation/pages/text_generator_page.dart';
import 'package:lingrow/feature/Ai/presentation/state/ai_bloc.dart';
import 'package:lingrow/feature/Auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:lingrow/feature/Auth/presentation/pages/sign_in_page.dart';
import 'package:lingrow/feature/Auth/presentation/pages/sign_up_page.dart';
import 'package:lingrow/feature/Card/domain/entity/card_entity.dart';
import 'package:lingrow/feature/Card/domain/entity/set_entity.dart';
import 'package:lingrow/feature/Card/presentation/pages/card_page.dart';
import 'package:lingrow/feature/Card/presentation/pages/home_page.dart';
import 'package:lingrow/feature/Card/presentation/pages/library_page.dart';
import 'package:lingrow/feature/Card/presentation/pages/practice_page.dart';
import 'package:lingrow/feature/Card/presentation/pages/set_page.dart';
import 'package:lingrow/feature/Card/presentation/state/card_bloc.dart';
import 'package:lingrow/firebase_options.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'dart:io';

import 'injection_container.dart' as di;

Future<void> initializeRevenueCat() async {
  // Platform-specific API keys
  String apiKey;
  if (!Platform.isIOS && !Platform.isAndroid) {
    throw UnsupportedError('Platform not supported');
  } else {
    apiKey = dotenv.get("REVENUE_CAT");
  }

  await Purchases.configure(PurchasesConfiguration(apiKey));
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: ".env");

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await initializeRevenueCat();

  await di.init();

  final authNotifier = AuthNotifier();

  final GoRouter router = GoRouter(
    refreshListenable: authNotifier,
    redirect: (context, state) {
      final user = FirebaseAuth.instance.currentUser;
      final isLoggedIn = user != null;

      // paths
      final loggingIn = state.matchedLocation == '/signin';
      final signingUp = state.matchedLocation == '/signup';
      final legal = state.matchedLocation == '/legal';
      // final onVerify = state.matchedLocation == '/verify';

      if (legal) return '/legal';

      // User is not logged in
      if (!isLoggedIn && !(loggingIn || signingUp)) return '/signup';

      return null;
    },
    initialLocation: "/splash",
    routes: [
      GoRoute(
        path: "/signin",
        pageBuilder: (context, state) => SignInPage().slideInTransition(state),
      ),
      GoRoute(
        path: "/signup",
        pageBuilder: (context, state) => SignUpPage().slideInTransition(state),
      ),
      GoRoute(
        path: "/card",
        pageBuilder: (context, state) {
          final extras = state.extra as Map<String, dynamic>?;
          final card = extras?["card"] as CardEntity?;
          final cardContent = extras?["content"] as String?;

          return CardPage(
            card: card,
            cardContent: cardContent,
          ).slideInTransition(state);
        },
      ),
      GoRoute(
        path: "/set",
        pageBuilder: (context, state) {
          final extras = state.extra as Map<String, dynamic>?;
          final set = extras?["set"] as SetEntity?;

          return SetPage(set: set).slideInTransition(state);
        },
      ),
      GoRoute(
        path: "/splash",
        pageBuilder: (context, state) {
          final extras = state.extra as Map<String, dynamic>?;
          final id = extras?["id"] as String?;

          return SplashPage(userId: id).slideInTransition(state);
        },
      ),
      GoRoute(
        path: "/practice",
        pageBuilder: (context, state) {
          final extras = state.extra as Map<String, dynamic>;
          final cards = extras["cards"] as List<CardEntity>;

          return PracticePage(cards: cards).slideInTransition(state);
        },
      ),
      GoRoute(
        path: "/language",
        pageBuilder: (context, state) {
          final extras = state.extra as Map<String, dynamic>?;
          final language = extras?["language"] as LanguageEntity?;

          return LanguagePage(language: language).slideInTransition(state);
        },
      ),
      GoRoute(
        path: "/legal",
        pageBuilder: (context, state) {
          final extras = state.extra as Map<String, dynamic>?;
          final fileName = extras?["fileName"] as String;

          return LegalPage(fileName: fileName).slideInTransition(state);
        },
      ),
      ShellRoute(
        routes: [
          GoRoute(
            path: "/home",
            pageBuilder: (context, state) =>
                HomePage().slideInTransition(state),
          ),
          GoRoute(
            path: "/library",
            pageBuilder: (context, state) =>
                LibraryPage().slideInTransition(state),
          ),
          GoRoute(
            path: "/textgenerator",
            pageBuilder: (context, state) =>
                TextGeneratorPage().slideInTransition(state),
          ),
          GoRoute(
            path: "/profile",
            pageBuilder: (context, state) =>
                ProfilePage().slideInTransition(state),
          ),
        ],
        builder: (context, state, child) => BottomNavBar(child: child),
      ),
    ],
  );

  runApp(MainApp(router: router));
}

class AuthNotifier extends ChangeNotifier {
  AuthNotifier() {
    FirebaseAuth.instance.authStateChanges().listen((_) => notifyListeners());
  }

  User? get user => FirebaseAuth.instance.currentUser;
}

class MainApp extends StatelessWidget {
  final GoRouter router;

  const MainApp({super.key, required this.router});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>(create: (context) => di.sl<ThemeCubit>()),
        BlocProvider<AuthBloc>(create: (context) => di.sl<AuthBloc>()),
        BlocProvider<CardBloc>(create: (context) => di.sl<CardBloc>()),
        BlocProvider<AppBloc>(create: (context) => di.sl<AppBloc>()),
        BlocProvider<AiBloc>(create: (context) => di.sl<AiBloc>()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeData>(
        builder: (context, state) {
          return MaterialApp.router(
            routerConfig: router,
            debugShowCheckedModeBanner: false,
            theme: state,
          );
        },
      ),
    );
  }
}

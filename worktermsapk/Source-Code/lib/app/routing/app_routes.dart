import 'package:flutter/material.dart';

import 'package:workterms/features/auth/presentation/login_screen.dart';
import 'package:workterms/features/auth/presentation/register_screen.dart';
import 'package:workterms/features/glossary/presentation/category_terms_screen.dart';
import 'package:workterms/features/glossary/presentation/term_detail_screen.dart';
import 'package:workterms/features/home/presentation/main_shell.dart';
import 'package:workterms/features/learn/presentation/clause_detail_screen.dart';
import 'package:workterms/features/learn/presentation/guide_detail_screen.dart';
import 'package:workterms/features/learn/presentation/scenario_detail_screen.dart';
import 'package:workterms/features/onboarding/presentation/onboarding_screen.dart';
import 'package:workterms/features/quiz/presentation/quiz_screen.dart';
import 'package:workterms/features/splash/presentation/splash_screen.dart';

/// Named routes used across WORKTERMS.
class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String term = '/term';
  static const String category = '/category';
  static const String quiz = '/quiz';
  static const String guide = '/guide';
  static const String clause = '/clause';
  static const String scenario = '/scenario';
}

/// Builds every route with a consistent, light-weight fade + slide transition.
class AppRouter {
  AppRouter._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final String? arg = settings.arguments is String
        ? settings.arguments as String
        : null;

    switch (settings.name) {
      case AppRoutes.splash:
        return _build(const SplashScreen(), settings, fadeOnly: true);
      case AppRoutes.onboarding:
        return _build(const OnboardingScreen(), settings, fadeOnly: true);
      case AppRoutes.login:
        return _build(const LoginScreen(), settings);
      case AppRoutes.register:
        return _build(const RegisterScreen(), settings);
      case AppRoutes.home:
        return _build(const MainShell(), settings, fadeOnly: true);
      case AppRoutes.term:
        return _build(
          TermDetailScreen(termId: arg ?? ''),
          settings,
          fadeOnly: true,
        );
      case AppRoutes.category:
        return _build(
          CategoryTermsScreen(categoryId: arg ?? 'contracts'),
          settings,
        );
      case AppRoutes.quiz:
        return _build(const QuizScreen(), settings);
      case AppRoutes.guide:
        return _build(GuideDetailScreen(guideId: arg ?? ''), settings);
      case AppRoutes.clause:
        return _build(ClauseDetailScreen(clauseId: arg ?? ''), settings);
      case AppRoutes.scenario:
        return _build(ScenarioDetailScreen(scenarioId: arg ?? ''), settings);
      default:
        return _build(const SplashScreen(), settings, fadeOnly: true);
    }
  }

  static PageRouteBuilder<dynamic> _build(
    Widget page,
    RouteSettings settings, {
    bool fadeOnly = false,
  }) {
    return PageRouteBuilder<dynamic>(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 380),
      reverseTransitionDuration: const Duration(milliseconds: 280),
      pageBuilder: (BuildContext context, Animation<double> animation,
              Animation<double> secondaryAnimation) =>
          page,
      transitionsBuilder: (BuildContext context, Animation<double> animation,
          Animation<double> secondaryAnimation, Widget child) {
        final CurvedAnimation curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        final Widget faded = FadeTransition(opacity: curved, child: child);
        if (fadeOnly) return faded;
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.06, 0),
            end: Offset.zero,
          ).animate(curved),
          child: faded,
        );
      },
    );
  }
}

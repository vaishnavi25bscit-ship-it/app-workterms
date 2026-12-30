import 'package:flutter/material.dart';

/// Spacing scale used across WORKTERMS layouts.
abstract final class AppSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;
  static const double huge = 40;
  static const double giant = 56;
}

/// Corner radius scale for cards, sheets, fields and buttons.
abstract final class AppRadii {
  static const double sm = 10;
  static const double md = 14;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double pill = 100;

  static const BorderRadius small = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius medium = BorderRadius.all(Radius.circular(md));
  static const BorderRadius large = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius extraLarge = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius card = BorderRadius.all(Radius.circular(xxl));
  static const BorderRadius pillRadius = BorderRadius.all(Radius.circular(pill));
}

/// Layout breakpoints and responsive horizontal gutters.
abstract final class AppBreakpoints {
  static const double compact = 360;
  static const double medium = 600;
  static const double expanded = 900;

  /// Maximum readable content width on tablets and large phones.
  static const double maxContentWidth = 720;

  static double horizontalPadding(double width) {
    if (width < compact) return 14;
    if (width < medium) return 18;
    if (width < expanded) return 28;
    return 40;
  }

  static bool isCompact(double width) => width < compact;
  static bool isTablet(double width) => width >= medium;
}

/// Shared elevation/shadows so surfaces feel consistent across themes.
abstract final class AppShadows {
  static List<BoxShadow> soft(Color color) => <BoxShadow>[
        BoxShadow(
          color: color,
          blurRadius: 18,
          offset: const Offset(0, 8),
        ),
      ];

  static List<BoxShadow> lifted(Color color) => <BoxShadow>[
        BoxShadow(
          color: color,
          blurRadius: 28,
          offset: const Offset(0, 14),
        ),
      ];
}

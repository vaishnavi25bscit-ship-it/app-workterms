import 'package:flutter/material.dart';

/// Brand colours used across every WORKTERMS surface.
class AppColors {
  AppColors._();

  static const Color navy = Color(0xFF0A1F44);
  static const Color navyDeep = Color(0xFF05152E);
  static const Color navyMid = Color(0xFF143766);
  static const Color royal = Color(0xFF1C4E94);

  static const Color gold = Color(0xFFD9AE4B);
  static const Color goldBright = Color(0xFFF2D58C);
  static const Color goldDark = Color(0xFFA97F24);

  static const Color ivory = Color(0xFFF6F4EE);
  static const Color parchment = Color(0xFFF2EBDD);
  static const Color white = Colors.white;
  static const Color slate = Color(0xFF516079);
  static const Color ink = Color(0xFF101B2E);
  static const Color emerald = Color(0xFF0F766E);
  static const Color success = Color(0xFF18855B);
  static const Color danger = Color(0xFFC8403A);
  static const Color warning = Color(0xFFD47B16);
  static const Color info = Color(0xFF2C6FD1);

  /// Prestige seal gradient used for legal-awareness hero accents.
  static const LinearGradient legalSealGradient = LinearGradient(
    colors: <Color>[Color(0xFF102E5B), Color(0xFF0A1F44), Color(0xFF05152E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient goldGradient = LinearGradient(
    colors: <Color>[Color(0xFFF5DF9F), gold, Color(0xFFC59634)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient navyGradient = LinearGradient(
    colors: <Color>[navyDeep, navy, navyMid],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient heroGradient = LinearGradient(
    colors: <Color>[Color(0xFF071B3B), Color(0xFF0F2E5C), Color(0xFF173F76)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient splashBackdrop = LinearGradient(
    colors: <Color>[Color(0xFF03102A), Color(0xFF061B3D), Color(0xFF0D2B58)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: <double>[0.0, 0.48, 1.0],
  );

  static const LinearGradient goldSheen = LinearGradient(
    colors: <Color>[Color(0xFFF8E7B5), Color(0xFFD9AE4B)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}

/// Theme-aware semantic colours exposed through [ThemeData.extensions].
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.surface,
    required this.surfaceAlt,
    required this.surfaceDeep,
    required this.gold,
    required this.goldSoft,
    required this.onGold,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.border,
    required this.success,
    required this.successSoft,
    required this.danger,
    required this.dangerSoft,
    required this.warning,
    required this.warningSoft,
    required this.shadow,
    required this.navy,
    required this.navyDeep,
  });

  final Color background;
  final Color surface;
  final Color surfaceAlt;
  final Color surfaceDeep;
  final Color gold;
  final Color goldSoft;
  final Color onGold;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color border;
  final Color success;
  final Color successSoft;
  final Color danger;
  final Color dangerSoft;
  final Color warning;
  final Color warningSoft;
  final Color shadow;
  final Color navy;
  final Color navyDeep;

  static const AppPalette light = AppPalette(
    background: Color(0xFFF6F4EE),
    surface: Colors.white,
    surfaceAlt: Color(0xFFEEF2F8),
    surfaceDeep: Color(0xFFE4EAF3),
    gold: Color(0xFFD9AE4B),
    goldSoft: Color(0xFFFBF2DB),
    onGold: Color(0xFF05152E),
    textPrimary: Color(0xFF0A1F44),
    textSecondary: Color(0xFF4E5D75),
    textMuted: Color(0xFF8794A8),
    border: Color(0xFFE3E8F0),
    success: Color(0xFF18855B),
    successSoft: Color(0xFFE4F4EC),
    danger: Color(0xFFC8403A),
    dangerSoft: Color(0xFFFBEAE8),
    warning: Color(0xFFD47B16),
    warningSoft: Color(0xFFFDF2E1),
    shadow: Color(0x160A1F44),
    navy: Color(0xFF0A1F44),
    navyDeep: Color(0xFF05152E),
  );

  static const AppPalette dark = AppPalette(
    background: Color(0xFF06142B),
    surface: Color(0xFF0C2244),
    surfaceAlt: Color(0xFF12305C),
    surfaceDeep: Color(0xFF193C6E),
    gold: Color(0xFFE1B858),
    goldSoft: Color(0xFF2E2917),
    onGold: Color(0xFF05152E),
    textPrimary: Color(0xFFF4F7FC),
    textSecondary: Color(0xFFB8C5DA),
    textMuted: Color(0xFF8192AD),
    border: Color(0xFF1D3A63),
    success: Color(0xFF52C794),
    successSoft: Color(0xFF11342A),
    danger: Color(0xFFF0837B),
    dangerSoft: Color(0xFF3B1C1B),
    warning: Color(0xFFF1B25B),
    warningSoft: Color(0xFF3A2B13),
    shadow: Color(0x66000000),
    navy: Color(0xFF0A1F44),
    navyDeep: Color(0xFF05152E),
  );

  @override
  AppPalette copyWith({
    Color? background,
    Color? surface,
    Color? surfaceAlt,
    Color? surfaceDeep,
    Color? gold,
    Color? goldSoft,
    Color? onGold,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? border,
    Color? success,
    Color? successSoft,
    Color? danger,
    Color? dangerSoft,
    Color? warning,
    Color? warningSoft,
    Color? shadow,
    Color? navy,
    Color? navyDeep,
  }) {
    return AppPalette(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceAlt: surfaceAlt ?? this.surfaceAlt,
      surfaceDeep: surfaceDeep ?? this.surfaceDeep,
      gold: gold ?? this.gold,
      goldSoft: goldSoft ?? this.goldSoft,
      onGold: onGold ?? this.onGold,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      border: border ?? this.border,
      success: success ?? this.success,
      successSoft: successSoft ?? this.successSoft,
      danger: danger ?? this.danger,
      dangerSoft: dangerSoft ?? this.dangerSoft,
      warning: warning ?? this.warning,
      warningSoft: warningSoft ?? this.warningSoft,
      shadow: shadow ?? this.shadow,
      navy: navy ?? this.navy,
      navyDeep: navyDeep ?? this.navyDeep,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceAlt: Color.lerp(surfaceAlt, other.surfaceAlt, t)!,
      surfaceDeep: Color.lerp(surfaceDeep, other.surfaceDeep, t)!,
      gold: Color.lerp(gold, other.gold, t)!,
      goldSoft: Color.lerp(goldSoft, other.goldSoft, t)!,
      onGold: Color.lerp(onGold, other.onGold, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      border: Color.lerp(border, other.border, t)!,
      success: Color.lerp(success, other.success, t)!,
      successSoft: Color.lerp(successSoft, other.successSoft, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      dangerSoft: Color.lerp(dangerSoft, other.dangerSoft, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningSoft: Color.lerp(warningSoft, other.warningSoft, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
      navy: Color.lerp(navy, other.navy, t)!,
      navyDeep: Color.lerp(navyDeep, other.navyDeep, t)!,
    );
  }
}

extension AppPaletteX on BuildContext {
  AppPalette get palette => Theme.of(this).extension<AppPalette>()!;
}

import 'package:flutter/material.dart';

import 'package:workterms/core/theme/app_colors.dart';

/// The WORKTERMS brand mark.
class AppLogo extends StatelessWidget {
  const AppLogo({
    super.key,
    this.size = 64,
    this.showWordmark = false,
    this.onDark = false,
    this.glow = true,
  });

  final double size;
  final bool showWordmark;
  final bool onDark;
  final bool glow;

  @override
  Widget build(BuildContext context) {
    final Widget mark = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.26),
        border: Border.all(
          color: AppColors.gold.withValues(alpha: 0.65),
          width: size > 56 ? 1.6 : 1.2,
        ),
        boxShadow: glow
            ? <BoxShadow>[
                BoxShadow(
                  color: AppColors.gold.withValues(alpha: onDark ? 0.28 : 0.18),
                  blurRadius: size * 0.42,
                  spreadRadius: size * 0.02,
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.24),
                  blurRadius: size * 0.24,
                  offset: Offset(0, size * 0.08),
                ),
              ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size * 0.24),
        child: Image.asset(
          'assets/branding/workterms_icon.png',
          fit: BoxFit.cover,
          filterQuality: FilterQuality.high,
        ),
      ),
    );

    if (!showWordmark) return mark;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        mark,
        SizedBox(width: size * 0.26),
        RichText(
          text: TextSpan(
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: size * 0.36,
              fontWeight: FontWeight.w800,
              letterSpacing: size * 0.035,
              color: onDark ? Colors.white : AppColors.navy,
            ),
            children: const <InlineSpan>[
              TextSpan(text: 'WORK'),
              TextSpan(
                text: 'TERMS',
                style: TextStyle(color: AppColors.gold),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class BrandWordmark extends StatelessWidget {
  const BrandWordmark({
    super.key,
    this.fontSize = 30,
    this.onDark = true,
    this.letterSpacing = 1.5,
  });

  final double fontSize;
  final bool onDark;
  final double letterSpacing;

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: fontSize,
          fontWeight: FontWeight.w800,
          letterSpacing: letterSpacing,
          color: onDark ? Colors.white : AppColors.navy,
        ),
        children: const <InlineSpan>[
          TextSpan(text: 'WORK'),
          TextSpan(
            text: 'TERMS',
            style: TextStyle(color: AppColors.gold),
          ),
        ],
      ),
    );
  }
}

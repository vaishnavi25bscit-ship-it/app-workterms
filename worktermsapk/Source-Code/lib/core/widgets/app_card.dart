import 'package:flutter/material.dart';

import 'package:workterms/core/theme/app_colors.dart';
import 'package:workterms/core/theme/app_tokens.dart';

/// Reusable legal-styled surface card with optional accent, header and tap.
class AppSurfaceCard extends StatelessWidget {
  const AppSurfaceCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.md),
    this.onTap,
    this.accent,
    this.elevated = true,
    this.borderRadius = AppRadii.card,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? accent;
  final bool elevated;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    final AppPalette p = context.palette;
    final Color borderColor = accent?.withValues(alpha: 0.45) ?? p.border;
    final Widget body = Container(
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: borderRadius,
        border: Border.all(color: borderColor),
        boxShadow: elevated ? AppShadows.soft(p.shadow) : null,
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
    return body;
  }
}

/// Compact labelled badge used for categories, difficulty and status.
class LegalPill extends StatelessWidget {
  const LegalPill({
    super.key,
    required this.label,
    this.icon,
    this.color,
    this.foregroundColor,
  });

  final String label;
  final IconData? icon;
  final Color? color;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    final AppPalette p = context.palette;
    final Color tint = color ?? p.gold;
    final Color fg = foregroundColor ?? p.onGold;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: tint,
        borderRadius: AppRadii.pillRadius,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (icon != null) ...<Widget>[
            Icon(icon, size: 13, color: fg),
            const SizedBox(width: 5),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: fg,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.3,
                ),
          ),
        ],
      ),
    );
  }
}

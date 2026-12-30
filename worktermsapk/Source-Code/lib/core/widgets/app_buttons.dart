import 'package:flutter/material.dart';

import 'package:workterms/core/theme/app_colors.dart';

/// Primary gold CTA with an animated arrow and loading state.
class GoldButton extends StatelessWidget {
  const GoldButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.loading = false,
    this.expand = true,
    this.trailingArrow = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool loading;
  final bool expand;
  final bool trailingArrow;

  @override
  Widget build(BuildContext context) {
    final AppPalette p = context.palette;
    final bool enabled = onPressed != null && !loading;
    final Widget content = Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        if (loading)
          const SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2.2,
              color: AppColors.navyDeep,
            ),
          )
        else if (icon != null)
          Icon(icon, size: 19, color: AppColors.navyDeep),
        if (loading || icon != null) const SizedBox(width: 10),
        Flexible(
          child: Text(
            label,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w700,
              fontSize: 14.5,
              color: AppColors.navyDeep,
            ),
          ),
        ),
        if (trailingArrow && !loading) ...<Widget>[
          const SizedBox(width: 8),
          const Icon(
            Icons.arrow_forward_rounded,
            size: 18,
            color: AppColors.navyDeep,
          ),
        ],
      ],
    );

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 180),
      opacity: enabled ? 1 : 0.55,
      child: Container(
        height: 54,
        width: expand ? double.infinity : null,
        decoration: BoxDecoration(
          gradient: AppColors.goldGradient,
          borderRadius: BorderRadius.circular(16),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: p.gold.withValues(alpha: 0.3),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: enabled ? onPressed : null,
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: expand ? 20 : 26),
              child: content,
            ),
          ),
        ),
      ),
    );
  }
}

/// Secondary button used on dark hero surfaces.
class GhostButton extends StatelessWidget {
  const GhostButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.onDark = false,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool onDark;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final Color foreground = onDark ? Colors.white : context.palette.textPrimary;
    return SizedBox(
      height: 50,
      width: expand ? double.infinity : null,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: icon == null ? const SizedBox.shrink() : Icon(icon, size: 18),
        label: Text(label),
        style: OutlinedButton.styleFrom(
          foregroundColor: foreground,
          backgroundColor: onDark
              ? Colors.white.withValues(alpha: 0.06)
              : Colors.transparent,
          side: BorderSide(
            color: onDark
                ? Colors.white.withValues(alpha: 0.24)
                : context.palette.border,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 22),
        ),
      ),
    );
  }
}

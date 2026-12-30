import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:workterms/state/learning_controller.dart';
import 'package:workterms/core/theme/app_colors.dart';

/// Bookmark toggle used on term cards and detail pages.
class BookmarkButton extends StatelessWidget {
  const BookmarkButton({
    super.key,
    required this.termId,
    this.onDark = false,
    this.size = 40,
    this.showSnackBar = true,
    this.kind = BookmarkKind.term,
  });

  final String termId;
  final bool onDark;
  final double size;
  final bool showSnackBar;
  final BookmarkKind kind;

  @override
  Widget build(BuildContext context) {
    final AppPalette p = context.palette;
    final LearningController learning = context.watch<LearningController>();
    final bool saved = learning.isBookmarked(termId, kind: kind);

    final Color bg = onDark
        ? Colors.white.withValues(alpha: saved ? 0.2 : 0.1)
        : (saved ? p.goldSoft : p.surfaceAlt);
    final Color fg = saved
        ? (onDark ? AppColors.goldBright : p.gold)
        : (onDark ? Colors.white : p.textSecondary);
    final Color border = saved
        ? AppColors.gold.withValues(alpha: 0.55)
        : (onDark ? Colors.white.withValues(alpha: 0.18) : p.border);

    return Semantics(
      button: true,
      label: saved ? 'Remove from saved items' : 'Save for later',
      child: Tooltip(
        message: saved ? 'Remove from saved' : 'Save for later',
        child: InkWell(
          borderRadius: BorderRadius.circular(size / 2),
          onTap: () async {
            await learning.toggleBookmark(termId, kind: kind);
            if (!showSnackBar || !context.mounted) return;
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  duration: const Duration(milliseconds: 1400),
                  content: Text(
                    saved
                        ? 'Removed from saved items'
                        : 'Saved — revisit it from the Saved tab',
                  ),
                ),
              );
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: bg,
              shape: BoxShape.circle,
              border: Border.all(color: border),
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              transitionBuilder: (Widget child, Animation<double> animation) {
                return ScaleTransition(scale: animation, child: child);
              },
              child: Icon(
                saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                key: ValueKey<bool>(saved),
                size: size * 0.52,
                color: fg,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

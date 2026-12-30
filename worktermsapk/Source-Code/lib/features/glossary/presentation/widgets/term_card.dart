import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:workterms/app/routing/app_routes.dart';
import 'package:workterms/core/theme/app_colors.dart';
import 'package:workterms/core/widgets/bookmark_button.dart';
import 'package:workterms/data/content/glossary_data.dart';
import 'package:workterms/data/models/glossary_term.dart';
import 'package:workterms/state/learning_controller.dart';

/// Rounded glossary result card used in search, category and saved lists.
class GlossaryTermCard extends StatelessWidget {
  const GlossaryTermCard({
    super.key,
    required this.term,
    this.highlight,
    this.showCategory = true,
    this.onOpen,
  });

  final GlossaryTerm term;
  final String? highlight;
  final bool showCategory;
  final VoidCallback? onOpen;

  TextSpan _highlighted(
    String text,
    TextStyle? style,
    Color accent,
  ) {
    final String needle = highlight?.trim() ?? '';
    if (needle.isEmpty) return TextSpan(text: text, style: style);
    final String lower = text.toLowerCase();
    final String lowerNeedle = needle.toLowerCase();
    final List<InlineSpan> spans = <InlineSpan>[];
    int start = 0;
    while (start < text.length) {
      final int index = lower.indexOf(lowerNeedle, start);
      if (index < 0) {
        spans.add(TextSpan(text: text.substring(start), style: style));
        break;
      }
      if (index > start) {
        spans.add(
          TextSpan(text: text.substring(start, index), style: style),
        );
      }
      spans.add(
        TextSpan(
          text: text.substring(index, index + needle.length),
          style: style?.copyWith(
            color: accent,
            fontWeight: FontWeight.w800,
            backgroundColor: accent.withValues(alpha: 0.12),
          ),
        ),
      );
      start = index + needle.length;
    }
    return TextSpan(children: spans);
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette p = context.palette;
    final GlossaryCategory category = categoryById(term.categoryId);
    final bool mastered = context.select<LearningController, bool>(
      (LearningController c) => c.isMastered(term.id),
    );

    return Container(
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: p.border),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: p.shadow,
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            onOpen?.call();
            AppNavigator.toTerm(context, term.id);
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: category.accent.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(category.icon, color: category.accent, size: 23),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Text.rich(
                              _highlighted(
                                term.term,
                                Theme.of(context).textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                p.gold,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (mastered)
                            Padding(
                              padding: const EdgeInsets.only(left: 4),
                              child: Tooltip(
                                message: 'Marked as understood',
                                child: Icon(
                                  Icons.verified_rounded,
                                  size: 17,
                                  color: p.success,
                                ),
                              ),
                            ),
                        ],
                      ),
                      if (showCategory) ...<Widget>[
                        const SizedBox(height: 3),
                        Text(
                          category.name,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.2,
                            color: category.accent,
                          ),
                        ),
                      ],
                      const SizedBox(height: 6),
                      Text.rich(
                        _highlighted(
                          term.simpleExplanation,
                          Theme.of(context).textTheme.bodySmall?.copyWith(
                                height: 1.55,
                                color: p.textSecondary,
                              ),
                          p.gold,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        term.definition,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 11,
                              height: 1.45,
                              color: p.textMuted,
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                BookmarkButton(termId: term.id, size: 38),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

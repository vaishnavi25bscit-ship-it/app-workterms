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
                            child: Text(
                              term.term,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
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
                      Text(
                        term.simpleExplanation,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              height: 1.55,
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

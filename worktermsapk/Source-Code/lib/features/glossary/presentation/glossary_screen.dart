import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:workterms/core/theme/app_colors.dart';
import 'package:workterms/core/widgets/animated_reveal.dart';
import 'package:workterms/data/content/category_data.dart';
import 'package:workterms/data/content/glossary_data.dart';
import 'package:workterms/data/models/glossary_term.dart';
import 'package:workterms/state/learning_controller.dart';
import 'package:workterms/features/glossary/presentation/widgets/term_card.dart';

/// Searchable, filterable glossary with suggestions and recent searches.
class GlossaryScreen extends StatefulWidget {
  const GlossaryScreen({super.key});

  @override
  State<GlossaryScreen> createState() => _GlossaryScreenState();
}

class _GlossaryScreenState extends State<GlossaryScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocus = FocusNode();

  String _query = '';
  String? _selectedCategory;
  bool _searchFocused = false;

  @override
  void initState() {
    super.initState();
    _searchFocus.addListener(_onFocusChanged);
  }

  @override
  void dispose() {
    _searchFocus.removeListener(_onFocusChanged);
    _searchFocus.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onFocusChanged() {
    if (_searchFocus.hasFocus != _searchFocused) {
      setState(() => _searchFocused = _searchFocus.hasFocus);
    }
  }

  void _onQueryChanged(String value) {
    setState(() => _query = value);
  }

  void _applySearch(String value) {
    _searchController.value = TextEditingValue(
      text: value,
      selection: TextSelection.collapsed(offset: value.length),
    );
    _searchFocus.unfocus();
    setState(() => _query = value);
    context.read<LearningController>().addSearch(value);
  }

  void _submitSearch(String value) {
    final String trimmed = value.trim();
    if (trimmed.isNotEmpty) {
      context.read<LearningController>().addSearch(trimmed);
    }
    setState(() => _query = value);
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _query = '');
  }

  void _resetFilters() {
    _clearSearch();
    setState(() => _selectedCategory = null);
  }

  List<GlossaryTerm> get _results {
    if (_query.trim().isNotEmpty) {
      final List<GlossaryTerm> found = searchGlossary(_query);
      if (_selectedCategory == null) return found;
      return found
          .where((GlossaryTerm t) => t.categoryId == _selectedCategory)
          .toList(growable: false);
    }
    if (_selectedCategory != null) {
      return termsInCategory(_selectedCategory!);
    }
    return List<GlossaryTerm>.of(kGlossaryTerms)
      ..sort((GlossaryTerm a, GlossaryTerm b) => a.term.compareTo(b.term));
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette p = context.palette;
    final LearningController learning = context.watch<LearningController>();
    final bool hasQuery = _query.trim().isNotEmpty;
    final List<String> suggestions =
        hasQuery ? searchSuggestions(_query, limit: 5) : const <String>[];
    final List<GlossaryTerm> results = _results;
    final bool showSuggestions =
        hasQuery && suggestions.isNotEmpty && _searchFocused;
    final bool hasFilters = hasQuery || _selectedCategory != null;

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1140),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Reveal(
                        child: _Header(
                          total: totalGlossaryCount,
                          savedCount: learning.savedIdsOf(BookmarkKind.term).length,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Reveal(
                        delay: const Duration(milliseconds: 80),
                        child: _SearchBox(
                          controller: _searchController,
                          focusNode: _searchFocus,
                          hasQuery: _query.isNotEmpty,
                          onChanged: _onQueryChanged,
                          onSubmitted: _submitSearch,
                          onClear: _clearSearch,
                        ),
                      ),
                      if (showSuggestions) ...<Widget>[
                        const SizedBox(height: 8),
                        _SuggestionPanel(
                          suggestions: suggestions,
                          query: _query,
                          onSelected: _applySearch,
                        ),
                      ],
                      if (!hasQuery) ...<Widget>[
                        const SizedBox(height: 12),
                        _QuickSearchChips(
                          onSelected: _applySearch,
                          onCategorySelected: (String id) {
                            setState(() => _selectedCategory = id);
                          },
                        ),
                      ],
                      if (!hasQuery &&
                          learning.searchHistory.isNotEmpty &&
                          (_searchFocused || _selectedCategory == null)) ...<Widget>[
                        const SizedBox(height: 16),
                        _RecentSearches(
                          history: learning.searchHistory,
                          onSelected: _applySearch,
                          onRemove: (String q) => learning.removeSearch(q),
                          onClearAll: learning.clearSearchHistory,
                        ),
                      ],
                      const SizedBox(height: 22),
                      _CategoryStrip(
                        selectedCategory: _selectedCategory,
                        onSelected: (String? id) {
                          setState(() => _selectedCategory = id);
                        },
                      ),
                      const SizedBox(height: 22),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              hasQuery
                                  ? '${results.length} ${results.length == 1 ? 'result' : 'results'} for "$_query"'
                                  : _selectedCategory == null
                                      ? 'All terms · A to Z'
                                      : '${categoryById(_selectedCategory!).name} · ${results.length} terms',
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                          ),
                          if (hasFilters)
                            TextButton.icon(
                              onPressed: _resetFilters,
                              icon: const Icon(Icons.restart_alt_rounded, size: 16),
                              label: const Text('Reset'),
                              style: TextButton.styleFrom(
                                foregroundColor: p.gold,
                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                minimumSize: const Size(0, 34),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (results.isEmpty)
            SliverToBoxAdapter(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1140),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: _NoResults(
                      query: _query,
                      suggestions: didYouMeanTitles(_query),
                      onClear: _resetFilters,
                      onSuggestion: _applySearch,
                    ),
                  ),
                ),
              ),
            )
          else
            SliverToBoxAdapter(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1140),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: LayoutBuilder(
                      builder: (BuildContext context, BoxConstraints constraints) {
                        if (constraints.maxWidth >= 800) {
                          return _TwoColumnResults(
                            results: results,
                            query: hasQuery ? _query : null,
                            highlight: hasQuery ? _query.trim() : null,
                            onOpen: _recordSearchOnOpen,
                          );
                        }
                        return Column(
                          children: <Widget>[
                            for (int i = 0; i < results.length; i++) ...<Widget>[
                              GlossaryTermCard(
                                term: results[i],
                                highlight: hasQuery ? _query.trim() : null,
                                onOpen: _recordSearchOnOpen,
                              ),
                              if (i != results.length - 1) const SizedBox(height: 12),
                            ],
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          const SliverToBoxAdapter(child: SizedBox(height: 36)),
        ],
      ),
    );
  }

  void _recordSearchOnOpen() {
    final String trimmed = _query.trim();
    if (trimmed.isNotEmpty) {
      context.read<LearningController>().addSearch(trimmed);
    }
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.total, required this.savedCount});

  final int total;
  final int savedCount;

  @override
  Widget build(BuildContext context) {
    final AppPalette p = context.palette;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Glossary',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                'Plain-language meanings for the words in your offer, payslip and rulebook.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: p.goldSoft,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: p.gold.withValues(alpha: 0.28)),
          ),
          child: Column(
            children: <Widget>[
              Text(
                '$total',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: 18,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? p.gold
                          : p.navy,
                    ),
              ),
              Text(
                'terms',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? p.gold
                          : p.navy,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SearchBox extends StatelessWidget {
  const _SearchBox({
    required this.controller,
    required this.focusNode,
    required this.hasQuery,
    required this.onChanged,
    required this.onSubmitted,
    required this.onClear,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool hasQuery;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final AppPalette p = context.palette;
    return Container(
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: p.border),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: p.shadow,
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        textInputAction: TextInputAction.search,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: p.textPrimary,
        ),
        decoration: InputDecoration(
          hintText: 'Search CTC, probation, notice period, POSH…',
          prefixIcon: const Padding(
            padding: EdgeInsets.only(left: 6, right: 2),
            child: Icon(Icons.search_rounded, size: 22),
          ),
          suffixIcon: hasQuery
              ? IconButton(
                  tooltip: 'Clear search',
                  onPressed: onClear,
                  icon: const Icon(Icons.close_rounded, size: 19),
                )
              : null,
          filled: false,
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 17),
        ),
      ),
    );
  }
}

class _SuggestionPanel extends StatelessWidget {
  const _SuggestionPanel({
    required this.suggestions,
    required this.query,
    required this.onSelected,
  });

  final List<String> suggestions;
  final String query;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final AppPalette p = context.palette;
    return Container(
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: p.border),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: p.shadow,
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Row(
              children: <Widget>[
                Icon(Icons.auto_awesome_rounded, size: 14, color: p.gold),
                const SizedBox(width: 6),
                Text(
                  'SUGGESTIONS',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        letterSpacing: 1,
                        color: p.gold,
                      ),
                ),
              ],
            ),
          ),
          for (final String suggestion in suggestions)
            InkWell(
              onTap: () => onSelected(suggestion),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
                child: Row(
                  children: <Widget>[
                    Icon(Icons.north_west_rounded, size: 15, color: p.textMuted),
                    const SizedBox(width: 11),
                    Expanded(
                      child: Text(
                        suggestion,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: p.textPrimary,
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                    ),
                    Icon(Icons.arrow_forward_rounded, size: 15, color: p.textMuted),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _RecentSearches extends StatelessWidget {
  const _RecentSearches({
    required this.history,
    required this.onSelected,
    required this.onRemove,
    required this.onClearAll,
  });

  final List<String> history;
  final ValueChanged<String> onSelected;
  final ValueChanged<String> onRemove;
  final VoidCallback onClearAll;

  @override
  Widget build(BuildContext context) {
    final AppPalette p = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Icon(Icons.history_rounded, size: 16, color: p.textMuted),
            const SizedBox(width: 6),
            Text(
              'Recent searches',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const Spacer(),
            TextButton(
              onPressed: onClearAll,
              style: TextButton.styleFrom(
                foregroundColor: p.textMuted,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                minimumSize: const Size(0, 30),
                textStyle: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              child: const Text('Clear all'),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: history
              .map(
                (String query) => InkWell(
                  borderRadius: BorderRadius.circular(100),
                  onTap: () => onSelected(query),
                  child: Container(
                    padding: const EdgeInsets.only(left: 12, right: 4, top: 6, bottom: 6),
                    decoration: BoxDecoration(
                      color: p.surface,
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(color: p.border),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Text(
                          query,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: p.textPrimary,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                        const SizedBox(width: 2),
                        Semantics(
                          button: true,
                          label: 'Remove $query from recent searches',
                          child: InkWell(
                            borderRadius: BorderRadius.circular(100),
                            onTap: () => onRemove(query),
                            child: Padding(
                              padding: const EdgeInsets.all(4),
                              child: Icon(
                                Icons.close_rounded,
                                size: 13,
                                color: p.textMuted,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

class _CategoryStrip extends StatelessWidget {
  const _CategoryStrip({
    required this.selectedCategory,
    required this.onSelected,
  });

  final String? selectedCategory;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) {
    final AppPalette p = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Text('Browse by category', style: Theme.of(context).textTheme.titleSmall),
            const Spacer(),
            Text(
              'Tap to filter',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 11),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          child: Row(
            children: <Widget>[
              _FilterCard(
                title: 'All terms',
                subtitle: '$totalGlossaryCount terms',
                icon: Icons.grid_view_rounded,
                accent: p.gold,
                selected: selectedCategory == null,
                onTap: () => onSelected(null),
              ),
              for (final GlossaryCategory category in kCategories) ...<Widget>[
                const SizedBox(width: 10),
                _FilterCard(
                  title: category.shortName,
                  subtitle: '${categoryTermCount(category.id)} terms',
                  icon: category.icon,
                  accent: category.accent,
                  selected: selectedCategory == category.id,
                  onTap: () => onSelected(category.id),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _FilterCard extends StatelessWidget {
  const _FilterCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accent,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color accent;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette p = context.palette;
    return PressableScale(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
        width: 148,
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          gradient: selected
              ? const LinearGradient(
                  colors: <Color>[Color(0xFF0B2349), Color(0xFF16407A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: selected ? null : p.surface,
          borderRadius: BorderRadius.circular(19),
          border: Border.all(
            color: selected ? AppColors.gold.withValues(alpha: 0.7) : p.border,
            width: selected ? 1.4 : 1,
          ),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: selected
                  ? AppColors.navy.withValues(alpha: 0.22)
                  : p.shadow,
              blurRadius: selected ? 20 : 12,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: selected
                        ? AppColors.gold.withValues(alpha: 0.18)
                        : accent.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(
                    icon,
                    size: 17,
                    color: selected ? AppColors.goldBright : accent,
                  ),
                ),
                const Spacer(),
                if (selected)
                  const Icon(
                    Icons.check_circle_rounded,
                    size: 17,
                    color: AppColors.goldBright,
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: selected ? Colors.white : p.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 1),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 10.5,
                    color: selected
                        ? Colors.white.withValues(alpha: 0.65)
                        : p.textMuted,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickSearchChips extends StatelessWidget {
  const _QuickSearchChips({
    required this.onSelected,
    required this.onCategorySelected,
  });

  final ValueChanged<String> onSelected;
  final ValueChanged<String> onCategorySelected;

  static const List<String> _quickTerms = <String>[
    'Salary',
    'Probation',
    'Notice Period',
    'PF',
    'Leave',
    'POSH',
  ];

  @override
  Widget build(BuildContext context) {
    final AppPalette p = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'Try a keyword or phrase',
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                letterSpacing: 0.6,
                color: p.textMuted,
              ),
        ),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          child: Row(
            children: <Widget>[
              for (final String term in _quickTerms) ...<Widget>[
                InkWell(
                  borderRadius: BorderRadius.circular(100),
                  onTap: () => onSelected(term),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: p.surface,
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(color: p.border),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Icon(Icons.search_rounded, size: 13, color: p.gold),
                        const SizedBox(width: 5),
                        Text(
                          term,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: p.textPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
              ],
              TextButton(
                onPressed: () => onCategorySelected('salary'),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  minimumSize: const Size(0, 32),
                ),
                child: const Text('Salary category'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TwoColumnResults extends StatelessWidget {
  const _TwoColumnResults({
    required this.results,
    required this.query,
    required this.highlight,
    required this.onOpen,
  });

  final List<GlossaryTerm> results;
  final String? query;
  final String? highlight;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final int half = (results.length / 2).ceil();
    final List<GlossaryTerm> left = results.sublist(0, half);
    final List<GlossaryTerm> right = results.sublist(half);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          child: Column(
            children: <Widget>[
              for (int i = 0; i < left.length; i++) ...<Widget>[
                GlossaryTermCard(
                  term: left[i],
                  highlight: highlight,
                  onOpen: onOpen,
                ),
                if (i != left.length - 1) const SizedBox(height: 12),
              ],
            ],
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            children: <Widget>[
              for (int i = 0; i < right.length; i++) ...<Widget>[
                GlossaryTermCard(
                  term: right[i],
                  highlight: highlight,
                  onOpen: onOpen,
                ),
                if (i != right.length - 1) const SizedBox(height: 12),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _NoResults extends StatelessWidget {
  const _NoResults({
    required this.query,
    required this.suggestions,
    required this.onClear,
    required this.onSuggestion,
  });

  final String query;
  final List<String> suggestions;
  final VoidCallback onClear;
  final ValueChanged<String> onSuggestion;

  static const List<String> _popular = <String>['Salary', 'Leave', 'Notice', 'Safety'];

  @override
  Widget build(BuildContext context) {
    final AppPalette p = context.palette;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 34),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: p.border),
      ),
      child: Column(
        children: <Widget>[
          Container(
            width: 74,
            height: 74,
            decoration: BoxDecoration(
              color: p.goldSoft,
              shape: BoxShape.circle,
              border: Border.all(color: p.gold.withValues(alpha: 0.3)),
            ),
            child: Icon(Icons.search_off_rounded, size: 34, color: p.gold),
          ),
          const SizedBox(height: 18),
          Text(
            'No terms matched "${query.trim()}"',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: Text(
              'We could not find that word or phrase in the glossary. Try a shorter keyword, check the spelling, or explore one of these popular terms.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          if (suggestions.isNotEmpty) ...<Widget>[
            const SizedBox(height: 14),
            Text(
              'Did you mean?',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: p.gold,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: suggestions
                  .map(
                    (String title) => ActionChip(
                      label: Text(title),
                      avatar: const Icon(
                        Icons.auto_fix_high_rounded,
                        size: 14,
                        color: AppColors.gold,
                      ),
                      onPressed: () => onSuggestion(title),
                    ),
                  )
                  .toList(),
            ),
          ],
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: _popular
                .map(
                  (String word) => ActionChip(
                    label: Text(word),
                    avatar: Icon(Icons.north_east_rounded, size: 14, color: p.gold),
                    onPressed: () => onSuggestion(word),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: 210,
            child: FilledButton.icon(
              onPressed: onClear,
              icon: const Icon(Icons.restart_alt_rounded, size: 18),
              label: const Text('Clear search'),
            ),
          ),
        ],
      ),
    );
  }
}

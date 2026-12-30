import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:workterms/core/theme/app_colors.dart';
import 'package:workterms/features/glossary/presentation/glossary_screen.dart';
import 'package:workterms/features/home/presentation/home_screen.dart';
import 'package:workterms/features/learn/presentation/learn_screen.dart';
import 'package:workterms/features/progress/presentation/progress_screen.dart';
import 'package:workterms/features/saved/presentation/saved_screen.dart';

/// Adaptive app shell with five primary destinations.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;
  int _learnSection = 0;
  int _learnRevision = 0;

  static const List<_Destination> _destinations = <_Destination>[
    _Destination('Home', Icons.home_rounded, Icons.home_outlined),
    _Destination('Glossary', Icons.menu_book_rounded, Icons.menu_book_outlined),
    _Destination('Learn', Icons.school_rounded, Icons.school_outlined),
    _Destination('Saved', Icons.bookmark_rounded, Icons.bookmark_border_rounded),
    _Destination('Progress', Icons.insights_rounded, Icons.insights_outlined),
  ];

  void _select(int index) {
    if (_index == index) return;
    HapticFeedback.selectionClick();
    setState(() => _index = index);
  }

  void _openLearn(int section) {
    setState(() {
      _learnSection = section;
      _learnRevision++;
      _index = 2;
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette p = context.palette;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    final List<Widget> pages = <Widget>[
      HomeScreen(
        onSelectTab: _select,
        onOpenLearn: _openLearn,
      ),
      const GlossaryScreen(),
      LearnScreen(
        key: ValueKey<String>('${_learnSection}_$_learnRevision'),
        initialSection: _learnSection,
      ),
      SavedScreen(
        onBrowseGlossary: () => _select(1),
        onBrowseLearn: () => _select(2),
      ),
      const ProgressScreen(),
    ];

    return PopScope(
      canPop: _index == 0,
      onPopInvokedWithResult: (bool didPop, Object? result) {
        if (!didPop && _index != 0) {
          setState(() => _index = 0);
        }
      },
      child: Scaffold(
        backgroundColor: p.background,
        body: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final bool wide = constraints.maxWidth >= 1024;
            if (wide) {
              return Row(
                children: <Widget>[
                  _WideNavigation(
                    selectedIndex: _index,
                    destinations: _destinations,
                    onSelected: _select,
                  ),
                  VerticalDivider(width: 1, color: p.border),
                  Expanded(
                    child: IndexedStack(index: _index, children: pages),
                  ),
                ],
              );
            }
            return IndexedStack(index: _index, children: pages);
          },
        ),
        bottomNavigationBar: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            if (constraints.maxWidth >= 1024) return const SizedBox.shrink();
            return _BottomNavigation(
              selectedIndex: _index,
              destinations: _destinations,
              onSelected: _select,
              isDark: isDark,
            );
          },
        ),
      ),
    );
  }
}

class _Destination {
  const _Destination(this.label, this.activeIcon, this.icon);

  final String label;
  final IconData activeIcon;
  final IconData icon;
}

class _BottomNavigation extends StatelessWidget {
  const _BottomNavigation({
    required this.selectedIndex,
    required this.destinations,
    required this.onSelected,
    required this.isDark,
  });

  final int selectedIndex;
  final List<_Destination> destinations;
  final ValueChanged<int> onSelected;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final AppPalette p = context.palette;
    return Container(
      decoration: BoxDecoration(
        color: p.surface,
        border: Border(top: BorderSide(color: p.border)),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: p.shadow,
            blurRadius: 24,
            offset: const Offset(0, -8),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 68,
          child: Row(
            children: List<Widget>.generate(destinations.length, (int i) {
              final bool active = i == selectedIndex;
              final _Destination destination = destinations[i];
              final Color activeColor =
                  isDark ? AppColors.goldBright : AppColors.navy;
              final Color inactiveColor = p.textMuted;
              return Expanded(
                child: Semantics(
                  button: true,
                  selected: active,
                  label: destination.label,
                  child: InkWell(
                    onTap: () => onSelected(i),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 260),
                          curve: Curves.easeOutCubic,
                          width: active ? 46 : 38,
                          height: 30,
                          decoration: BoxDecoration(
                            color: active
                                ? (isDark
                                    ? AppColors.gold.withValues(alpha: 0.16)
                                    : AppColors.navy.withValues(alpha: 0.08))
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Icon(
                            active ? destination.activeIcon : destination.icon,
                            size: 21,
                            color: active ? activeColor : inactiveColor,
                          ),
                        ),
                        const SizedBox(height: 3),
                        AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 220),
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 10.5,
                            fontWeight:
                                active ? FontWeight.w700 : FontWeight.w500,
                            color: active ? activeColor : inactiveColor,
                          ),
                          child: Text(
                            destination.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _WideNavigation extends StatelessWidget {
  const _WideNavigation({
    required this.selectedIndex,
    required this.destinations,
    required this.onSelected,
  });

  final int selectedIndex;
  final List<_Destination> destinations;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final AppPalette p = context.palette;
    return Container(
      width: 232,
      color: p.surface,
      child: SafeArea(
        right: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 22, 16, 26),
              child: Text(
                'WORKTERMS',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                  color: p.textPrimary,
                ),
              ),
            ),
            for (int i = 0; i < destinations.length; i++)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                child: _WideDestinationTile(
                  destination: destinations[i],
                  active: i == selectedIndex,
                  onTap: () => onSelected(i),
                ),
              ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Clear terms. Confident decisions.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WideDestinationTile extends StatelessWidget {
  const _WideDestinationTile({
    required this.destination,
    required this.active,
    required this.onTap,
  });

  final _Destination destination;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette p = context.palette;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: active
              ? (isDark
                  ? AppColors.gold.withValues(alpha: 0.14)
                  : AppColors.navy.withValues(alpha: 0.07))
              : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: <Widget>[
            Icon(
              active ? destination.activeIcon : destination.icon,
              size: 20,
              color: active ? p.gold : p.textSecondary,
            ),
            const SizedBox(width: 12),
            Text(
              destination.label,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13.5,
                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                color: active ? p.textPrimary : p.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'package:workterms/app/routing/app_routes.dart';
import 'package:workterms/core/theme/app_colors.dart';
import 'package:workterms/core/widgets/apk_download_button.dart';
import 'package:workterms/core/widgets/app_buttons.dart';
import 'package:workterms/core/widgets/app_logo.dart';
import 'package:workterms/state/auth_controller.dart';
import 'package:workterms/features/onboarding/presentation/onboarding_illustrations.dart';

class _OnboardingPageData {
  const _OnboardingPageData({
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.highlight,
    required this.points,
  });

  final String eyebrow;
  final String title;
  final String description;
  final String highlight;
  final List<String> points;
}

const List<_OnboardingPageData> _pages = <_OnboardingPageData>[
  _OnboardingPageData(
    eyebrow: 'WELCOME TO WORKTERMS',
    title: 'Work agreements,\nmade simple.',
    description:
        'Decode offer letters, salary structures and workplace policies in plain language — so you know exactly what you are signing.',
    highlight: '123 plain-language terms',
    points: <String>[
      'Decode offer letters, CTC and salary structures',
      'Understand probation, notice periods and clauses',
      'Search any employment term in seconds',
    ],
  ),
  _OnboardingPageData(
    eyebrow: 'EMPLOYEE RIGHTS',
    title: 'Know your rights.\nOwn your work life.',
    description:
        'From fair wages and working hours to leave, safety and dignity at work, learn the protections that stand behind you in India.',
    highlight: 'Rights that protect you',
    points: <String>[
      'Fair wages, working hours and overtime',
      'Leave, safety, dignity and equality at work',
      'Know what to ask before you sign',
    ],
  ),
  _OnboardingPageData(
    eyebrow: 'EMPLOYER RESPONSIBILITIES',
    title: 'Good work starts\nwith fair duties.',
    description:
        'Understand what every employer owes — timely salary, safe workplaces, statutory benefits and fair treatment for every team member.',
    highlight: 'Fair duties for every team',
    points: <String>[
      'Timely salary and statutory benefits',
      'Safe, respectful and inclusive workplaces',
      'Clear policies, feedback and fair exit',
    ],
  ),
];

/// Three-step introduction shown automatically after the splash screen.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToNext() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 460),
        curve: Curves.easeOutCubic,
      );
    } else {
      _finishOnboarding();
    }
  }

  void _goToPrevious() {
    if (_currentPage == 0) return;
    _pageController.previousPage(
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
    );
  }

  void _goToPage(int index) {
    if (index == _currentPage) return;
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
    );
  }

  void _finishOnboarding() {
    final bool signedIn = context.read<AuthController>().isAuthenticated;
    if (signedIn) {
      AppNavigator.replaceWithHome(context);
    } else {
      AppNavigator.toLogin(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isLast = _currentPage == _pages.length - 1;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.navyDeep,
        body: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            const DecoratedBox(
              decoration: BoxDecoration(gradient: AppColors.splashBackdrop),
            ),
            const _OnboardingBackdrop(),
            SafeArea(
              child: Column(
                children: <Widget>[
                  _TopBar(
                    onSkip: _finishOnboarding,
                    showSkip: !isLast,
                  ),
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: _pages.length,
                      onPageChanged: (int index) {
                        setState(() => _currentPage = index);
                      },
                      itemBuilder: (BuildContext context, int index) {
                        return _PageContent(
                          data: _pages[index],
                          index: index,
                        );
                      },
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(22, 2, 22, 6),
                    child: ApkDownloadButton(
                      onDark: true,
                      alignment: Alignment.center,
                    ),
                  ),
                  _BottomControls(
                    currentPage: _currentPage,
                    isLast: isLast,
                    onNext: _goToNext,
                    onBack: _goToPrevious,
                    onSelectPage: _goToPage,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.onSkip, required this.showSkip});

  final VoidCallback onSkip;
  final bool showSkip;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 10, 16, 4),
      child: Row(
        children: <Widget>[
          const AppLogo(size: 38, showWordmark: true, onDark: true, glow: false),
          const Spacer(),
          AnimatedOpacity(
            duration: const Duration(milliseconds: 250),
            opacity: showSkip ? 1 : 0,
            child: IgnorePointer(
              ignoring: !showSkip,
              child: TextButton(
                onPressed: onSkip,
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white.withValues(alpha: 0.78),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                ),
                child: const Text('Skip'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PageContent extends StatelessWidget {
  const _PageContent({required this.data, required this.index});

  final _OnboardingPageData data;
  final int index;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool wide = constraints.maxWidth >= 880;
        final double illustrationWidth = wide
            ? (constraints.maxWidth * 0.44).clamp(320.0, 500.0)
            : (constraints.maxWidth * 0.76).clamp(220.0, 340.0);

        final Widget illustration = SizedBox(
          width: illustrationWidth,
          child: OnboardingIllustration(pageIndex: index),
        );

        final Widget copy = _PageCopy(data: data);

        if (wide) {
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1180),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 48),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      flex: 11,
                      child: Center(child: illustration),
                    ),
                    const SizedBox(width: 48),
                    Expanded(
                      flex: 9,
                      child: SingleChildScrollView(child: copy),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(26, 6, 26, 14),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: (constraints.maxHeight - 20).clamp(0.0, double.infinity),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                illustration,
                const SizedBox(height: 22),
                copy,
              ],
            ),
          ),
        );
      },
    );
  }
}

class _PageCopy extends StatelessWidget {
  const _PageCopy({required this.data});

  final _OnboardingPageData data;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.gold.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: AppColors.gold.withValues(alpha: 0.32)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Icon(
                Icons.auto_awesome_rounded,
                size: 13,
                color: AppColors.goldBright,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  data.eyebrow,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.3,
                    color: AppColors.goldBright,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Text(
          data.title,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 33,
            height: 1.16,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.8,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 14),
        Container(
          width: 44,
          height: 3,
          decoration: BoxDecoration(
            gradient: AppColors.goldGradient,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          data.description,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14,
            height: 1.7,
            fontWeight: FontWeight.w400,
            color: Colors.white.withValues(alpha: 0.78),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: <Widget>[
            Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
              ),
              child: const Icon(
                Icons.check_rounded,
                size: 15,
                color: AppColors.goldBright,
              ),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                data.highlight,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: Column(
            children: <Widget>[
              for (int i = 0; i < data.points.length; i++) ...<Widget>[
                if (i > 0) const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      width: 18,
                      height: 18,
                      margin: const EdgeInsets.only(top: 1),
                      decoration: BoxDecoration(
                        color: AppColors.gold.withValues(alpha: 0.18),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        size: 12,
                        color: AppColors.goldBright,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        data.points[i],
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12.5,
                          height: 1.45,
                          fontWeight: FontWeight.w500,
                          color: Colors.white.withValues(alpha: 0.86),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _BottomControls extends StatelessWidget {
  const _BottomControls({
    required this.currentPage,
    required this.isLast,
    required this.onNext,
    required this.onBack,
    required this.onSelectPage,
  });

  final int currentPage;
  final bool isLast;
  final VoidCallback onNext;
  final VoidCallback onBack;
  final ValueChanged<int> onSelectPage;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 22),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Row(
                  children: List<Widget>.generate(_pages.length, (int index) {
                    final bool active = index == currentPage;
                    return Semantics(
                      button: true,
                      label: 'Go to page ${index + 1}',
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => onSelectPage(index),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 320),
                            curve: Curves.easeOutCubic,
                            margin: const EdgeInsets.only(right: 8),
                            width: active ? 32 : 9,
                            height: 9,
                            decoration: BoxDecoration(
                              gradient: active ? AppColors.goldGradient : null,
                              color: active
                                  ? null
                                  : Colors.white.withValues(alpha: 0.22),
                              borderRadius: BorderRadius.circular(99),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              if (currentPage > 0) ...<Widget>[
                _RoundBackButton(onTap: onBack),
                const SizedBox(width: 12),
              ],
              GoldButton(
                label: isLast ? 'Get Started' : 'Next',
                onPressed: onNext,
                expand: false,
                icon: isLast ? Icons.rocket_launch_rounded : null,
                trailingArrow: !isLast,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoundBackButton extends StatelessWidget {
  const _RoundBackButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Previous page',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.07),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
          ),
          child: const Icon(
            Icons.arrow_back_rounded,
            color: Colors.white,
            size: 20,
          ),
        ),
      ),
    );
  }
}

class _OnboardingBackdrop extends StatelessWidget {
  const _OnboardingBackdrop();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: <Widget>[
          Positioned(
            top: -140,
            right: -120,
            child: Container(
              width: 380,
              height: 380,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: <Color>[
                    AppColors.gold.withValues(alpha: 0.16),
                    AppColors.gold.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -160,
            left: -140,
            child: Container(
              width: 420,
              height: 420,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: <Color>[
                    AppColors.royal.withValues(alpha: 0.35),
                    AppColors.royal.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

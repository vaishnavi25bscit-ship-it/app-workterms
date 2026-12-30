import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:workterms/core/theme/app_colors.dart';

/// Bespoke, code-drawn illustrations for the three onboarding pages.
/// Each scene is authored on a 360 x 360 canvas so it scales cleanly on phones
/// and wide screens without any external image assets.
class OnboardingIllustration extends StatefulWidget {
  const OnboardingIllustration({super.key, required this.pageIndex});

  final int pageIndex;

  @override
  State<OnboardingIllustration> createState() => _OnboardingIllustrationState();
}

class _OnboardingIllustrationState extends State<OnboardingIllustration>
    with SingleTickerProviderStateMixin {
  late final AnimationController _float;

  @override
  void initState() {
    super.initState();
    _float = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();
  }

  @override
  void dispose() {
    _float.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.04,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          return FittedBox(
            fit: BoxFit.contain,
            child: SizedBox(
              width: 360,
              height: 346,
              child: AnimatedBuilder(
                animation: _float,
                builder: (BuildContext context, _) {
                  return _Scene(
                    pageIndex: widget.pageIndex,
                    t: _float.value,
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Scene extends StatelessWidget {
  const _Scene({required this.pageIndex, required this.t});

  final int pageIndex;
  final double t;

  double _bob(double phase, {double amplitude = 7}) =>
      math.sin((t + phase) * math.pi * 2) * amplitude;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        // Ambient backplate.
        Positioned.fill(
          child: Container(
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(44),
              gradient: const LinearGradient(
                colors: <Color>[Color(0xFF0B2550), Color(0xFF061630)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.09),
              ),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.35),
                  blurRadius: 36,
                  offset: const Offset(0, 20),
                ),
              ],
            ),
          ),
        ),
        Positioned.fill(
          child: CustomPaint(painter: _SceneBackdropPainter(t)),
        ),
        if (pageIndex == 0) ..._termsScene() else if (pageIndex == 1) ..._rightsScene() else ..._dutiesScene(),
      ],
    );
  }

  // ---------------------------------------------------------------- page 1
  List<Widget> _termsScene() {
    return <Widget>[
      Positioned(
        left: 78,
        top: 68,
        child: Transform.translate(
          offset: Offset(0, _bob(0.1, amplitude: 5)),
          child: Transform.rotate(
            angle: -0.085,
            child: const _DocumentSheet(),
          ),
        ),
      ),
      Positioned(
        left: 170,
        top: 172,
        child: Transform.translate(
          offset: Offset(0, _bob(0.35, amplitude: 6)),
          child: const _MagnifierBadge(),
        ),
      ),
      Positioned(
        left: 38,
        top: 86,
        child: Transform.translate(
          offset: Offset(0, _bob(0.55, amplitude: 5)),
          child: const _FloatingChip(
            label: 'Offer Letter',
            icon: Icons.mail_outline_rounded,
          ),
        ),
      ),
      Positioned(
        right: 20,
        top: 58,
        child: Transform.translate(
          offset: Offset(0, _bob(0.2, amplitude: 6)),
          child: const _FloatingChip(
            label: 'CTC',
            icon: Icons.currency_rupee_rounded,
            filled: true,
          ),
        ),
      ),
      Positioned(
        right: 24,
        bottom: 88,
        child: Transform.translate(
          offset: Offset(0, _bob(0.7, amplitude: 5)),
          child: const _FloatingChip(
            label: 'Notice Period',
            icon: Icons.timer_outlined,
          ),
        ),
      ),
      Positioned(
        left: 34,
        bottom: 70,
        child: Transform.translate(
          offset: Offset(0, _bob(0.45, amplitude: 4)),
          child: const _GoldSeal(icon: Icons.balance_rounded),
        ),
      ),
      _sparkle(left: 62, top: 46, phase: 0.2),
      _sparkle(right: 74, top: 140, phase: 0.6, small: true),
      _sparkle(left: 104, bottom: 34, phase: 0.8, small: true),
    ];
  }

  // ---------------------------------------------------------------- page 2
  List<Widget> _rightsScene() {
    return <Widget>[
      Positioned(
        left: 92,
        top: 46,
        child: Transform.translate(
          offset: Offset(0, _bob(0.05, amplitude: 5)),
          child: const _ShieldHero(),
        ),
      ),
      Positioned(
        left: 18,
        top: 140,
        child: Transform.translate(
          offset: Offset(0, _bob(0.3, amplitude: 6)),
          child: const _RightCard(
            icon: Icons.payments_rounded,
            title: 'Fair Wages',
            color: Color(0xFF2E7D5B),
          ),
        ),
      ),
      Positioned(
        right: 12,
        top: 118,
        child: Transform.translate(
          offset: Offset(0, _bob(0.5, amplitude: 6)),
          child: const _RightCard(
            icon: Icons.health_and_safety_rounded,
            title: 'Safe Workplace',
            color: Color(0xFF2E5FA8),
          ),
        ),
      ),
      Positioned(
        left: 66,
        bottom: 44,
        child: Transform.translate(
          offset: Offset(0, _bob(0.75, amplitude: 5)),
          child: const _RightCard(
            icon: Icons.beach_access_rounded,
            title: 'Leave & Rest',
            color: Color(0xFFB8892B),
          ),
        ),
      ),
      Positioned(
        right: 18,
        bottom: 78,
        child: Transform.translate(
          offset: Offset(0, _bob(0.9, amplitude: 4)),
          child: const _GoldSeal(icon: Icons.verified_rounded),
        ),
      ),
      _sparkle(left: 54, top: 70, phase: 0.15),
      _sparkle(right: 58, top: 62, phase: 0.55, small: true),
      _sparkle(right: 94, bottom: 28, phase: 0.8, small: true),
    ];
  }

  // ---------------------------------------------------------------- page 3
  List<Widget> _dutiesScene() {
    return <Widget>[
      Positioned(
        left: 86,
        top: 42,
        child: Transform.translate(
          offset: Offset(0, _bob(0.08, amplitude: 5)),
          child: const _ChecklistBoard(),
        ),
      ),
      Positioned(
        left: 20,
        top: 118,
        child: Transform.translate(
          offset: Offset(0, _bob(0.45, amplitude: 6)),
          child: Container(
            width: 74,
            height: 74,
            decoration: BoxDecoration(
              gradient: AppColors.goldGradient,
              borderRadius: BorderRadius.circular(24),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: AppColors.gold.withValues(alpha: 0.35),
                  blurRadius: 22,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: const Icon(
              Icons.handshake_rounded,
              color: AppColors.navyDeep,
              size: 36,
            ),
          ),
        ),
      ),
      Positioned(
        right: 14,
        top: 82,
        child: Transform.translate(
          offset: Offset(0, _bob(0.65, amplitude: 6)),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(Icons.groups_rounded, size: 17, color: AppColors.navy),
                SizedBox(width: 6),
                Text(
                  'For every team',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.navy,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      Positioned(
        left: 24,
        bottom: 66,
        child: Transform.translate(
          offset: Offset(0, _bob(0.3, amplitude: 5)),
          child: Container(
            width: 82,
            height: 82,
            decoration: BoxDecoration(
              color: const Color(0xFF153A6D),
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
            ),
            child: const Icon(
              Icons.volunteer_activism_rounded,
              color: AppColors.goldBright,
              size: 36,
            ),
          ),
        ),
      ),
      Positioned(
        right: 24,
        bottom: 44,
        child: Transform.translate(
          offset: Offset(0, _bob(0.85, amplitude: 4)),
          child: const _GoldSeal(icon: Icons.balance_rounded),
        ),
      ),
      _sparkle(left: 48, top: 52, phase: 0.25),
      _sparkle(right: 68, top: 176, phase: 0.62, small: true),
      _sparkle(left: 122, bottom: 26, phase: 0.85, small: true),
    ];
  }

  Widget _sparkle({
    double? left,
    double? right,
    double? top,
    double? bottom,
    required double phase,
    bool small = false,
  }) {
    final double pulse = 0.55 + 0.45 * math.sin((t + phase) * math.pi * 2);
    return Positioned(
      left: left,
      right: right,
      top: top,
      bottom: bottom,
      child: Opacity(
        opacity: pulse,
        child: Icon(
          Icons.auto_awesome_rounded,
          size: small ? 12 : 17,
          color: AppColors.goldBright,
        ),
      ),
    );
  }
}

class _SceneBackdropPainter extends CustomPainter {
  const _SceneBackdropPainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final Offset c = size.center(Offset.zero);
    final Paint ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = Colors.white.withValues(alpha: 0.055);
    for (int i = 0; i < 4; i++) {
      canvas.drawCircle(c, 86.0 + i * 38, ring);
    }
    final Paint glow = Paint()
      ..shader = RadialGradient(
        colors: <Color>[
          AppColors.gold.withValues(alpha: 0.18 + 0.04 * math.sin(t * math.pi * 2)),
          AppColors.gold.withValues(alpha: 0),
        ],
      ).createShader(Rect.fromCircle(center: const Offset(290, 46), radius: 160));
    canvas.drawCircle(const Offset(290, 46), 160, glow);
    canvas.drawCircle(
      const Offset(50, 310),
      120,
      Paint()
        ..shader = RadialGradient(
          colors: <Color>[
            AppColors.royal.withValues(alpha: 0.35),
            AppColors.royal.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: const Offset(50, 310), radius: 120)),
    );
  }

  @override
  bool shouldRepaint(covariant _SceneBackdropPainter oldDelegate) =>
      oldDelegate.t != t;
}

class _DocumentSheet extends StatelessWidget {
  const _DocumentSheet();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 190,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFDFCF8),
        borderRadius: BorderRadius.circular(20),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 26,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: AppColors.navy,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: const Icon(
                  Icons.description_rounded,
                  color: AppColors.goldBright,
                  size: 16,
                ),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    _Line(width: 60, color: AppColors.navy, height: 5),
                    SizedBox(height: 5),
                    _Line(width: 38, color: Color(0xFFC9CFDA), height: 4),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const _Line(width: 110, color: AppColors.gold, height: 5),
          const SizedBox(height: 10),
          const _Line(width: 86, height: 4),
          const SizedBox(height: 7),
          const _Line(width: 104, height: 4),
          const SizedBox(height: 7),
          const _Line(width: 70, height: 4),
          const Spacer(),
          Row(
            children: <Widget>[
              const Expanded(child: _Line(width: 60, height: 4)),
              Container(
                width: 26,
                height: 26,
                decoration: const BoxDecoration(
                  color: AppColors.gold,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  size: 15,
                  color: AppColors.navyDeep,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({
    required this.width,
    this.height = 5,
    this.color = const Color(0xFFDDE2EA),
  });

  final double width;
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(99),
      ),
    );
  }
}

class _MagnifierBadge extends StatelessWidget {
  const _MagnifierBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 112,
      height: 112,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppColors.goldGradient,
        border: Border.all(color: Colors.white.withValues(alpha: 0.7), width: 3),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: AppColors.gold.withValues(alpha: 0.4),
            blurRadius: 30,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Container(
        width: 68,
        height: 68,
        decoration: BoxDecoration(
          color: AppColors.navyDeep,
          borderRadius: BorderRadius.circular(24),
        ),
        alignment: Alignment.center,
        child: const Text(
          'W',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 43,
            height: 1.1,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

class _FloatingChip extends StatelessWidget {
  const _FloatingChip({
    required this.label,
    required this.icon,
    this.filled = false,
  });

  final String label;
  final IconData icon;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: filled ? AppColors.gold : Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: 15, color: AppColors.navy),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.navy,
            ),
          ),
        ],
      ),
    );
  }
}

class _GoldSeal extends StatelessWidget {
  const _GoldSeal({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 66,
      height: 66,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppColors.goldGradient,
        border: Border.all(color: Colors.white.withValues(alpha: 0.55), width: 2),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.28),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Icon(icon, color: AppColors.navyDeep, size: 31),
    );
  }
}

class _ShieldHero extends StatelessWidget {
  const _ShieldHero();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 176,
      height: 196,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          Container(
            width: 170,
            height: 170,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.05),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            ),
          ),
          Container(
            width: 128,
            height: 128,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: <Color>[Color(0xFFF7E4AE), AppColors.gold],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(58),
                topRight: Radius.circular(58),
                bottomLeft: Radius.circular(58),
                bottomRight: Radius.circular(92),
              ).copyWith(bottomRight: const Radius.circular(70)),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: AppColors.gold.withValues(alpha: 0.38),
                  blurRadius: 34,
                  offset: const Offset(0, 14),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: const Icon(
              Icons.verified_user_rounded,
              color: AppColors.navyDeep,
              size: 64,
            ),
          ),
          Positioned(
            top: 2,
            right: 14,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(100),
              ),
              child: const Text(
                'Your rights',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.navy,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RightCard extends StatelessWidget {
  const _RightCard({
    required this.icon,
    required this.title,
    required this.color,
  });

  final IconData icon;
  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.26),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.13),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(width: 9),
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: AppColors.navy,
            ),
          ),
        ],
      ),
    );
  }
}

class _ChecklistBoard extends StatelessWidget {
  const _ChecklistBoard();

  @override
  Widget build(BuildContext context) {
    const List<(String, IconData)> items = <(String, IconData)>[
      ('Pay on time', Icons.payments_rounded),
      ('Safe workplace', Icons.health_and_safety_rounded),
      ('PF, ESI & benefits', Icons.volunteer_activism_rounded),
      ('Respect & dignity', Icons.handshake_rounded),
    ];

    return Container(
      width: 190,
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 18),
      decoration: BoxDecoration(
        color: const Color(0xFFFDFCF8),
        borderRadius: BorderRadius.circular(24),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.32),
            blurRadius: 28,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.navy,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Icon(
                  Icons.fact_check_rounded,
                  size: 18,
                  color: AppColors.goldBright,
                ),
              ),
              const SizedBox(width: 9),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Employer duties',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.navy,
                      ),
                    ),
                    SizedBox(height: 2),
                    _Line(width: 64, height: 4, color: Color(0xFFC9CFDA)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          for (int i = 0; i < items.length; i++) ...<Widget>[
            Row(
              children: <Widget>[
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: i.isEven
                        ? const Color(0xFF1F8A70)
                        : AppColors.gold,
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    size: 14,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 9),
                Icon(items[i].$2, size: 15, color: AppColors.navy),
                const SizedBox(width: 5),
                Expanded(
                  child: Text(
                    items[i].$1,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.navy,
                    ),
                  ),
                ),
              ],
            ),
            if (i != items.length - 1) const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

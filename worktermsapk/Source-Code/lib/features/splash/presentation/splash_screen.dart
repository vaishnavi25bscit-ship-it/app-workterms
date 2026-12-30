import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:workterms/app/routing/app_routes.dart';
import 'package:workterms/core/theme/app_colors.dart';
import 'package:workterms/core/widgets/app_logo.dart';

/// Branded animated launch screen. Automatically continues to onboarding.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _entry;
  late final AnimationController _ambient;
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
    _entry = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1700),
    )..forward();
    _ambient = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();

    _navigationTimer = Timer(const Duration(milliseconds: 3300), () {
      if (!mounted) return;
      AppNavigator.toOnboarding(context);
    });
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _entry.dispose();
    _ambient.dispose();
    super.dispose();
  }

  Animation<double> _interval(double begin, double end) {
    return CurvedAnimation(
      parent: _entry,
      curve: Interval(begin, end, curve: Curves.easeOutCubic),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Size screen = MediaQuery.sizeOf(context);
    final bool compact = screen.height < 660 || screen.width < 360;
    final double ringSize = compact ? 150 : 184;
    final Animation<double> logoScale = CurvedAnimation(
      parent: _entry,
      curve: const Interval(0.05, 0.62, curve: Curves.easeOutBack),
    );
    final Animation<double> wordmark = _interval(0.28, 0.7);
    final Animation<double> tagline = _interval(0.5, 0.86);
    final Animation<double> footer = _interval(0.68, 1);

    return Scaffold(
      backgroundColor: AppColors.navyDeep,
      body: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          const DecoratedBox(
            decoration: BoxDecoration(gradient: AppColors.splashBackdrop),
          ),
          AnimatedBuilder(
            animation: _ambient,
            builder: (BuildContext context, _) {
              return CustomPaint(
                painter: _SplashBackdropPainter(_ambient.value),
              );
            },
          ),
          SafeArea(
            child: Column(
              children: <Widget>[
                const Spacer(flex: 3),
                AnimatedBuilder(
                  animation: Listenable.merge(<Listenable>[_entry, _ambient]),
                  builder: (BuildContext context, _) {
                    return Transform.scale(
                      scale: 0.62 + 0.38 * logoScale.value,
                      child: Opacity(
                        opacity: _entry.value.clamp(0.0, 1.0),
                        child: SizedBox(
                          width: ringSize,
                          height: ringSize,
                          child: Stack(
                            alignment: Alignment.center,
                            children: <Widget>[
                              CustomPaint(
                                size: Size.square(ringSize),
                                painter: _OrbitRingPainter(
                                  progress: _ambient.value,
                                ),
                              ),
                              Container(
                                width: ringSize * 0.68,
                                height: ringSize * 0.68,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white.withValues(alpha: 0.04),
                                  border: Border.all(
                                    color: AppColors.gold.withValues(alpha: 0.45),
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: AppLogo(
                                  size: ringSize * 0.54,
                                  glow: true,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 30),
                FadeTransition(
                  opacity: wordmark,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.35),
                      end: Offset.zero,
                    ).animate(wordmark),
                    child: const BrandWordmark(fontSize: 34, letterSpacing: 2.4),
                  ),
                ),
                const SizedBox(height: 14),
                FadeTransition(
                  opacity: tagline,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.4),
                      end: Offset.zero,
                    ).animate(tagline),
                    child: Column(
                      children: <Widget>[
                        Container(
                          width: 38,
                          height: 2,
                          decoration: BoxDecoration(
                            gradient: AppColors.goldGradient,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 28),
                          child: Text(
                            'Understand Your Work, Know Your Rights',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14.5,
                              height: 1.5,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.5,
                              color: Colors.white.withValues(alpha: 0.9),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (!compact) ...[
                  const SizedBox(height: 24),
                  FadeTransition(
                    opacity: tagline,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 8,
                        runSpacing: 8,
                        children: const <Widget>[
                          _SplashPillar(
                            icon: Icons.description_outlined,
                            label: 'Work Agreements',
                          ),
                          _SplashPillar(
                            icon: Icons.balance_rounded,
                            label: 'Employee Rights',
                          ),
                          _SplashPillar(
                            icon: Icons.handshake_outlined,
                            label: 'Employer Duties',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                const Spacer(flex: 4),
                FadeTransition(
                  opacity: footer,
                  child: Padding(
                    padding: EdgeInsets.only(bottom: compact ? 18 : 30),
                    child: Column(
                      children: <Widget>[
                        AnimatedBuilder(
                          animation: _ambient,
                          builder: (BuildContext context, _) {
                            return _GoldDots(progress: _ambient.value);
                          },
                        ),
                        const SizedBox(height: 14),
                        SizedBox(
                          width: 120,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(99),
                            child: LinearProgressIndicator(
                              value: _entry.value.clamp(0.0, 1.0),
                              minHeight: 2.5,
                              backgroundColor:
                                  Colors.white.withValues(alpha: 0.12),
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                AppColors.gold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'WORK AGREEMENTS  •  RIGHTS  •  RESPONSIBILITIES',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 9.5,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1.7,
                            color: Colors.white.withValues(alpha: 0.48),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Educational guide only — not legal advice',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 9.5,
                            fontWeight: FontWeight.w400,
                            color: Colors.white.withValues(alpha: 0.38),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SplashPillar extends StatelessWidget {
  const _SplashPillar({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: 13, color: AppColors.goldBright),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              color: Colors.white.withValues(alpha: 0.86),
            ),
          ),
        ],
      ),
    );
  }
}

class _GoldDots extends StatelessWidget {
  const _GoldDots({required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List<Widget>.generate(3, (int index) {
        final double phase = (progress - index * 0.18) % 1;
        final double pulse = math.sin(phase * math.pi).clamp(0.0, 1.0);
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Container(
            width: 6 + 3 * pulse,
            height: 6 + 3 * pulse,
            decoration: BoxDecoration(
              color: AppColors.gold.withValues(alpha: 0.38 + 0.62 * pulse),
              shape: BoxShape.circle,
            ),
          ),
        );
      }),
    );
  }
}

class _OrbitRingPainter extends CustomPainter {
  const _OrbitRingPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = size.center(Offset.zero);
    final double radius = size.width / 2 - 4;

    final Paint base = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = Colors.white.withValues(alpha: 0.14);
    canvas.drawCircle(center, radius, base);

    final Paint dashed = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = AppColors.gold.withValues(alpha: 0.38);
    const int dashes = 48;
    for (int i = 0; i < dashes; i++) {
      if (i.isOdd) continue;
      final double start = (i / dashes) * math.pi * 2 + progress * math.pi * 0.4;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius - 8),
        start,
        (math.pi * 2 / dashes) * 0.7,
        false,
        dashed,
      );
    }

    final double sweepStart = progress * math.pi * 2 - math.pi / 2;
    final Paint arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round
      ..shader = const SweepGradient(
        startAngle: 0,
        endAngle: math.pi * 1.5,
        colors: <Color>[Color(0x00D9AE4B), AppColors.gold, AppColors.goldBright],
        stops: <double>[0.0, 0.55, 1.0],
        transform: GradientRotation(-math.pi / 2),
      ).createShader(Rect.fromCircle(center: center, radius: radius));

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      sweepStart,
      math.pi * 0.62,
      false,
      arc,
    );

    // Travelling gold spark on the orbit.
    final Offset spark = Offset(
      center.dx + radius * math.cos(sweepStart + math.pi * 0.62),
      center.dy + radius * math.sin(sweepStart + math.pi * 0.62),
    );
    canvas.drawCircle(
      spark,
      7,
      Paint()..color = AppColors.gold.withValues(alpha: 0.22),
    );
    canvas.drawCircle(spark, 3.2, Paint()..color = AppColors.goldBright);
  }

  @override
  bool shouldRepaint(covariant _OrbitRingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class _SplashBackdropPainter extends CustomPainter {
  const _SplashBackdropPainter(this.progress);

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final Offset topRight = Offset(size.width * 0.94, size.height * 0.08);
    final Offset bottomLeft = Offset(size.width * 0.04, size.height * 0.9);

    final Paint glow = Paint()
      ..shader = RadialGradient(
        colors: <Color>[
          AppColors.gold.withValues(alpha: 0.17),
          AppColors.gold.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromCircle(center: topRight, radius: size.width * 0.72));
    canvas.drawCircle(topRight, size.width * 0.72, glow);

    final Paint blueGlow = Paint()
      ..shader = RadialGradient(
        colors: <Color>[
          AppColors.royal.withValues(alpha: 0.34),
          AppColors.royal.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromCircle(center: bottomLeft, radius: size.width * 0.8));
    canvas.drawCircle(bottomLeft, size.width * 0.8, blueGlow);

    final Paint ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1
      ..color = Colors.white.withValues(alpha: 0.07);
    for (int i = 0; i < 4; i++) {
      canvas.drawCircle(topRight, 80.0 + i * 58, ring);
    }
    for (int i = 0; i < 3; i++) {
      canvas.drawCircle(bottomLeft, 90.0 + i * 70, ring);
    }

    // Slow drifting gold dust.
    final Paint dust = Paint()..color = AppColors.gold.withValues(alpha: 0.35);
    final List<Offset> points = <Offset>[
      Offset(size.width * 0.14, size.height * 0.2),
      Offset(size.width * 0.82, size.height * 0.3),
      Offset(size.width * 0.2, size.height * 0.63),
      Offset(size.width * 0.86, size.height * 0.72),
      Offset(size.width * 0.68, size.height * 0.14),
      Offset(size.width * 0.3, size.height * 0.88),
    ];
    for (int i = 0; i < points.length; i++) {
      final double drift = math.sin((progress + i / points.length) * math.pi * 2);
      final double opacity = 0.18 + 0.32 * ((drift + 1) / 2);
      canvas.drawCircle(
        points[i] + Offset(0, drift * 9),
        1.8 + (i % 3) * 0.9,
        dust..color = AppColors.gold.withValues(alpha: opacity),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _SplashBackdropPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

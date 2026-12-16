import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/l10n_extension.dart';

class SplashGauge extends StatefulWidget {
  const SplashGauge({super.key});

  @override
  State<SplashGauge> createState() => _SplashGaugeState();
}

class _SplashGaugeState extends State<SplashGauge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final l10n = context.l10n;

    final background = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: isDark
          ? const <Color>[Color(0xFF0B1F19), Color(0xFF060D0A)]
          : const <Color>[Color(0xFF0D4F3C), Color(0xFF06281E)],
    );
    final accent = isDark ? AppColors.primaryLight : AppColors.amber;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: SizedBox.expand(
        child: DecoratedBox(
          decoration: BoxDecoration(gradient: background),
          child: SafeArea(
            child: Column(
              children: [
                const Spacer(flex: 4),
                SizedBox(
                  width: 268,
                  height: 268,
                  child: AnimatedBuilder(
                    animation: _controller,
                    builder: (context, _) {
                      final t = reduceMotion
                          ? 1.0
                          : Curves.easeInOutCubic.transform(_controller.value);
                      return CustomPaint(
                        painter: _GaugePainter(
                          progress: t,
                          tickColor: Colors.white.withValues(alpha: 0.22),
                          trackColor: Colors.white.withValues(alpha: 0.12),
                          arcColor: accent,
                        ),
                        child: Center(
                          child: Container(
                            width: 140,
                            height: 140,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withValues(alpha: 0.07),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.10),
                              ),
                            ),
                            child: Center(
                              child: Image.asset(
                                'assets/splash/splash_logo.png',
                                width: 76,
                                height: 76,
                                excludeFromSemantics: true,
                                color: Colors.white,
                                colorBlendMode: BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 40),
                Text(
                  l10n.appName,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                    letterSpacing: isArabic ? 0 : 0.6,
                  ),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Text(
                    l10n.tagline,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.7),
                      height: 1.6,
                    ),
                  ),
                ),
                const Spacer(flex: 5),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// بترسم ٤٨ شرطة حوالين دايرة (زي عدّاد العربية) + مسار باهت + القوس الملوّن.
class _GaugePainter extends CustomPainter {
  const _GaugePainter({
    required this.progress,
    required this.tickColor,
    required this.trackColor,
    required this.arcColor,
  });

  /// ١٣٥° بالراديان: القوس بيبدأ من تحت شمال ويلف ٢٧٠°.
  static const double _startAngle = 2.356194490192345;
  static const double _sweepAngle = 4.71238898038469;

  final double progress;
  final Color tickColor;
  final Color trackColor;
  final Color arcColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final tickPaint = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 2
      ..color = tickColor;
    for (var i = 0; i <= 48; i++) {
      final angle = _startAngle + _sweepAngle * (i / 48);
      final isMajor = i % 6 == 0;
      final inner = radius - (isMajor ? 14.0 : 8.0);
      final direction = Offset(math.cos(angle), math.sin(angle));
      canvas.drawLine(
        center + direction * inner,
        center + direction * (radius - 1),
        tickPaint,
      );
    }

    final arcRect = Rect.fromCircle(center: center, radius: radius - 26);
    canvas.drawArc(
      arcRect,
      _startAngle,
      _sweepAngle,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = trackColor,
    );

    final double value = progress.clamp(0.0, 1.0).toDouble();
    if (value <= 0) return;

    canvas.drawArc(
      arcRect,
      _startAngle,
      _sweepAngle * value,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round
        ..color = arcColor,
    );

    final head = _startAngle + _sweepAngle * value;
    canvas.drawCircle(
      center + Offset(math.cos(head), math.sin(head)) * (radius - 26),
      3.5,
      Paint()..color = arcColor,
    );
  }

  @override
  bool shouldRepaint(covariant _GaugePainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.arcColor != arcColor ||
      oldDelegate.tickColor != tickColor;
}

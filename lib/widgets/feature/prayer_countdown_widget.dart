import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/color_constants.dart';
import '../../core/constants/app_constants.dart';
import '../../themes/app_typography.dart';

class PrayerCountdownWidget extends StatefulWidget {
  final String nextPrayerName;
  final Duration duration;
  final LinearGradient prayerGradient;
  final Color prayerColor;
  final VoidCallback? onPrayerTimeReached;

  const PrayerCountdownWidget({
    super.key,
    required this.nextPrayerName,
    required this.duration,
    required this.prayerGradient,
    required this.prayerColor,
    this.onPrayerTimeReached,
  });

  @override
  State<PrayerCountdownWidget> createState() => _PrayerCountdownWidgetState();
}

class _PrayerCountdownWidgetState extends State<PrayerCountdownWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _countdownController;
  late Animation<double> _arcAnimation;
  bool _isCelebrating = false;

  @override
  void initState() {
    super.initState();
    _countdownController = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _arcAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _countdownController,
        curve: Curves.linear,
      ),
    );
    _countdownController.forward();
  }

  @override
  void didUpdateWidget(PrayerCountdownWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.nextPrayerName != widget.nextPrayerName) {
      _countdownController.reset();
      _countdownController.duration = widget.duration;
      _countdownController.forward();
      _isCelebrating = false;
    }
  }

  @override
  void dispose() {
    _countdownController.dispose();
    super.dispose();
  }

  void _onCelebrationComplete() {
    setState(() => _isCelebrating = false);
    widget.onPrayerTimeReached?.call();
  }

  void _handleCelebrationTap() {
    _onCelebrationComplete();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final hours = widget.duration.inHours;
    final minutes = widget.duration.inMinutes.remainder(60);
    final seconds = widget.duration.inSeconds.remainder(60);
    final timeString =
        '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';

    return Container(
      decoration: BoxDecoration(
        gradient: widget.prayerGradient,
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Next Prayer',
                  style: AppTypography.caption.copyWith(
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  widget.nextPrayerName,
                  style: AppTypography.h3.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                SizedBox(
                  width: 160,
                  height: 160,
                  child: CustomPaint(
                    painter: _CountdownArcPainter(
                      progress: _arcAnimation.value,
                      color: widget.prayerColor,
                      isDark: isDark,
                    ),
                    child: Center(
                      child: Text(
                        timeString,
                        style: GoogleFonts.poppins(
                          fontSize: 28,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(5, (index) {
                    final prayerColors = [
                      AppColors.fajrColor,
                      AppColors.dhuhrColor,
                      AppColors.asrColor,
                      AppColors.maghribColor,
                      AppColors.ishaColor,
                    ];
                    final isActive = index > 2;
                    return Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isActive
                            ? prayerColors[index]
                            : Colors.white.withOpacity(0.3),
                        border: Border.all(
                          color: isActive
                              ? prayerColors[index]
                              : Colors.white.withOpacity(0.1),
                          width: 2,
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
          if (_isCelebrating)
            Positioned.fill(
              child: GestureDetector(
                onTap: _handleCelebrationTap,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppRadius.xl),
                    gradient: RadialGradient(
                      colors: [
                        Colors.white.withOpacity(0.3),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms);
  }
}

class _CountdownArcPainter extends CustomPainter {
  final double progress;
  final Color color;
  final bool isDark;

  _CountdownArcPainter({
    required this.progress,
    required this.color,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width, size.height) / 2 - 12;

    final bgPaint = Paint()
      ..color = Colors.white.withOpacity(0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, bgPaint);

    final sweepAngle = 2 * pi * progress;

    if (sweepAngle > 0) {
      final gradientPaint = Paint()
        ..shader = SweepGradient(
          center: Alignment.center,
          startAngle: -pi / 2,
          endAngle: -pi / 2 + sweepAngle,
          colors: [
            color.withOpacity(0.6),
            color,
            Colors.white,
          ],
        ).createShader(Rect.fromCircle(center: center, radius: radius))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -pi / 2,
        sweepAngle,
        false,
        gradientPaint,
      );
    }
  }

  @override
  bool shouldRepaint(_CountdownArcPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/color_constants.dart';
import '../../themes/app_typography.dart';

class AchievementBadge extends StatelessWidget {
  final IconData icon;
  final String title;
  final double progress;
  final bool isUnlocked;
  final DateTime? unlockDate;
  final double size;

  const AchievementBadge({
    super.key,
    required this.icon,
    required this.title,
    this.progress = 0.0,
    this.isUnlocked = false,
    this.unlockDate,
    this.size = 80,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: CustomPaint(
            painter: _ProgressRingPainter(
              progress: progress,
              isUnlocked: isUnlocked,
              isDark: isDark,
            ),
            child: Center(
              child: Container(
                width: size * 0.72,
                height: size * 0.72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isUnlocked
                      ? AppColors.gold.withOpacity(0.15)
                      : (isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.04)),
                  border: Border.all(
                    color: isUnlocked
                        ? AppColors.gold.withOpacity(0.4)
                        : (isDark ? Colors.white12 : Colors.black12),
                    width: 1.5,
                  ),
                ),
                child: Icon(
                  icon,
                  size: size * 0.36,
                  color: isUnlocked
                      ? AppColors.gold
                      : (isDark ? Colors.white24 : Colors.black26),
                ),
              ),
            ),
          ).animate(
            target: isUnlocked ? 1 : 0,
          ).shimmer(
            duration: 1500.ms,
            color: isUnlocked ? AppColors.goldLight.withOpacity(0.3) : Colors.transparent,
          ).scale(
            begin: Offset.zero,
            duration: 500.ms,
            curve: Curves.elasticOut,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          title,
          style: AppTypography.caption.copyWith(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: isUnlocked
                ? (isDark ? Colors.white70 : Colors.black87)
                : (isDark ? Colors.white24 : Colors.black26),
          ),
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        if (isUnlocked && unlockDate != null)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              '${unlockDate!.month}/${unlockDate!.day}/${unlockDate!.year}',
              style: AppTypography.caption.copyWith(
                fontSize: 9,
                color: isDark ? Colors.white30 : Colors.black26,
              ),
            ),
          ),
        if (!isUnlocked && unlockDate == null)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              '${(progress * 100).toInt()}%',
              style: AppTypography.caption.copyWith(
                fontSize: 9,
                color: isDark ? Colors.white30 : Colors.black26,
              ),
            ),
          ),
      ],
    );
  }
}

class _ProgressRingPainter extends CustomPainter {
  final double progress;
  final bool isUnlocked;
  final bool isDark;

  _ProgressRingPainter({
    required this.progress,
    required this.isUnlocked,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 3;
    final strokeWidth = 3.0;

    final bgPaint = Paint()
      ..color = (isDark ? Colors.white : Colors.black).withOpacity(0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, bgPaint);

    if (progress > 0) {
      final progressPaint = Paint()
        ..color = isUnlocked ? AppColors.gold : AppColors.primary
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -pi / 2,
        2 * pi * progress,
        false,
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(_ProgressRingPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.isUnlocked != isUnlocked;
}

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/color_constants.dart';
import '../../themes/app_typography.dart';

class PrayerTimesRow extends StatelessWidget {
  final List<PrayerTimeItem> prayers;
  final String activePrayerName;

  const PrayerTimesRow({
    super.key,
    required this.prayers,
    required this.activePrayerName,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Row(
        children: prayers.map((prayer) {
          final isActive = prayer.name == activePrayerName;
          final isPast = _isPastPrayer(prayer);
          final color = prayer.color;

          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: AnimatedContainer(
              duration: 300.ms,
              width: 72,
              padding: const EdgeInsets.symmetric(
                vertical: AppSpacing.sm,
                horizontal: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                gradient: isActive
                    ? LinearGradient(
                        colors: [
                          color.withOpacity(0.3),
                          color.withOpacity(0.1),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      )
                    : null,
                color: isActive
                    ? null
                    : (isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.03)),
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: isActive
                    ? Border.all(color: color.withOpacity(0.5), width: 1.5)
                    : null,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    'assets/icons/prayer/${prayer.name.toLowerCase()}.svg',
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      isActive
                          ? color
                          : (isPast
                              ? (isDark ? Colors.white30 : Colors.black26)
                              : (isDark ? Colors.white54 : Colors.black54)),
                      BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    prayer.name,
                    style: AppTypography.caption.copyWith(
                      fontSize: 11,
                      fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                      color: isActive
                          ? color
                          : (isPast
                              ? (isDark ? Colors.white30 : Colors.black26)
                              : (isDark ? Colors.white54 : Colors.black54)),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    prayer.time,
                    style: AppTypography.caption.copyWith(
                      fontSize: 10,
                      fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                      color: isActive
                          ? color
                          : (isDark ? Colors.white38 : Colors.black38),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isActive
                          ? color
                          : Colors.transparent,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  bool _isPastPrayer(PrayerTimeItem prayer) {
    return prayer.name != activePrayerName && !_isUpcoming(prayer);
  }

  bool _isUpcoming(PrayerTimeItem prayer) {
    return prayer.name == activePrayerName;
  }
}

class PrayerTimeItem {
  final String name;
  final String time;
  final Color color;

  const PrayerTimeItem({
    required this.name,
    required this.time,
    this.color = AppColors.primary,
  });
}

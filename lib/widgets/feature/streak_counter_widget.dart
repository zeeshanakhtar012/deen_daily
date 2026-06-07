import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/color_constants.dart';
import '../../themes/app_typography.dart';

class StreakCounterWidget extends StatefulWidget {
  final int currentStreak;
  final int previousStreak;
  final List<bool> weekDays;

  const StreakCounterWidget({
    super.key,
    required this.currentStreak,
    required this.previousStreak,
    this.weekDays = const [true, true, true, true, false, false, false],
  });

  @override
  State<StreakCounterWidget> createState() => _StreakCounterWidgetState();
}

class _StreakCounterWidgetState extends State<StreakCounterWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _fireController;
  late Animation<double> _fireScale;
  bool _showFireAnimation = false;

  @override
  void initState() {
    super.initState();
    _fireController = AnimationController(
      vsync: this,
      duration: 600.ms,
    );
    _fireScale = Tween<double>(begin: 1.0, end: 1.4).animate(
      CurvedAnimation(parent: _fireController, curve: Curves.elasticOut),
    );

    if (widget.currentStreak > widget.previousStreak) {
      _triggerFireAnimation();
    }
  }

  @override
  void didUpdateWidget(StreakCounterWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.currentStreak > oldWidget.currentStreak) {
      _triggerFireAnimation();
    }
  }

  void _triggerFireAnimation() {
    setState(() => _showFireAnimation = true);
    _fireController.forward().then((_) {
      _fireController.reverse().then((_) {
        if (mounted) setState(() => _showFireAnimation = false);
      });
    });
  }

  @override
  void dispose() {
    _fireController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, Color(0xFFEA580C)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (_showFireAnimation)
                ScaleTransition(
                  scale: _fireScale,
                  child: const Text('🔥', style: TextStyle(fontSize: 32)),
                )
              else
                const Text('🔥', style: TextStyle(fontSize: 28)),
              const SizedBox(width: AppSpacing.sm),
              AnimatedSwitcher(
                duration: 400.ms,
                transitionBuilder: (child, animation) =>
                    ScaleTransition(scale: animation, child: child),
                child: Text(
                  '${widget.currentStreak}',
                  key: ValueKey(widget.currentStreak),
                  style: GoogleFonts.poppins(
                    fontSize: 36,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(
                'day streak',
                style: AppTypography.body2.copyWith(
                  color: Colors.white.withOpacity(0.85),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(widget.weekDays.length, (index) {
              final dayLabels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
              final isFilled = widget.weekDays[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isFilled
                            ? Colors.white
                            : Colors.white.withOpacity(0.2),
                        border: !isFilled
                            ? Border.all(
                                color: Colors.white.withOpacity(0.3),
                                width: 1.5,
                              )
                            : null,
                      ),
                      child: isFilled
                          ? const Icon(Icons.check, size: 16, color: AppColors.primary)
                          : null,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      dayLabels[index],
                      style: AppTypography.caption.copyWith(
                        fontSize: 10,
                        color: Colors.white.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
          const SizedBox(height: AppSpacing.sm),
          if (widget.currentStreak >= 7)
            _MilestoneBanner(days: widget.currentStreak),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.2, curve: Curves.easeOutCubic);
  }
}

class _MilestoneBanner extends StatelessWidget {
  final int days;

  const _MilestoneBanner({required this.days});

  String get _message {
    if (days >= 100) return '100-Day Streak! Amazing!';
    if (days >= 30) return '30-Day Streak! Keep going!';
    if (days >= 7) return '7-Day Streak! Well done!';
    return '';
  }

  @override
  Widget build(BuildContext context) {
    if (_message.isEmpty) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('🏆', style: TextStyle(fontSize: 16)),
          const SizedBox(width: AppSpacing.xs),
          Text(
            _message,
            style: AppTypography.caption.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    ).animate().scale(
      begin: Offset.zero,
      duration: 500.ms,
      curve: Curves.elasticOut,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:share_plus/share_plus.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/color_constants.dart';
import '../../themes/app_typography.dart';
import '../common/glass_card.dart';
import '../common/arabic_text.dart';

enum DuaReference { quran, hadith, other }

class DuaCard extends StatefulWidget {
  final String arabicText;
  final String transliteration;
  final String translation;
  final String? reference;
  final DuaReference duaReference;
  final int repeatCount;
  final int targetCount;
  final VoidCallback? onPlayAudio;
  final VoidCallback? onBookmark;
  final VoidCallback? onMemorize;
  final bool isBookmarked;

  const DuaCard({
    super.key,
    required this.arabicText,
    required this.transliteration,
    required this.translation,
    this.reference,
    this.duaReference = DuaReference.quran,
    this.repeatCount = 0,
    this.targetCount = 0,
    this.onPlayAudio,
    this.onBookmark,
    this.onMemorize,
    this.isBookmarked = false,
  });

  @override
  State<DuaCard> createState() => _DuaCardState();
}

class _DuaCardState extends State<DuaCard> with SingleTickerProviderStateMixin {
  int _currentCount = 0;

  @override
  void initState() {
    super.initState();
    _currentCount = widget.repeatCount;
  }

  void _incrementCounter() {
    if (widget.targetCount > 0 && _currentCount < widget.targetCount) {
      setState(() => _currentCount++);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final progress = widget.targetCount > 0
        ? (_currentCount / widget.targetCount).clamp(0.0, 1.0)
        : 0.0;

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.gold.withOpacity(0.08),
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: ArabicText(
              widget.arabicText,
              style: AppTypography.arabicLarge.copyWith(
                color: AppColors.gold,
                height: 2.0,
              ),
              useGoldenGlow: true,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            widget.transliteration,
            style: AppTypography.body2.copyWith(
              fontStyle: FontStyle.italic,
              color: Colors.grey[500],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            widget.translation,
            style: AppTypography.body1.copyWith(
              color: isDark ? Colors.white70 : Colors.black87,
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),
          if (widget.reference != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: _referenceColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(AppRadius.full),
                ),
                child: Text(
                  widget.reference!,
                  style: AppTypography.caption.copyWith(
                    color: _referenceColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          if (widget.targetCount > 0) ...[
            GestureDetector(
              onTap: _incrementCounter,
              child: CircularPercentIndicator(
                radius: 28,
                percent: progress,
                center: Text(
                  '$_currentCount',
                  style: AppTypography.body2.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                progressColor: AppColors.primary,
                backgroundColor: (isDark ? Colors.white : Colors.black)
                    .withOpacity(0.1),
                lineWidth: 4,
                circularStrokeCap: CircularStrokeCap.round,
                animation: true,
              ).animate().scale(
                duration: 200.ms,
                begin: Offset.zero,
                curve: Curves.elasticOut,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.onPlayAudio != null)
                _DuaActionButton(
                  icon: Icons.play_circle_fill,
                  color: AppColors.primary,
                  label: 'Play',
                  onPressed: widget.onPlayAudio!,
                ),
              if (widget.onPlayAudio != null)
                const SizedBox(width: AppSpacing.sm),
              _DuaActionButton(
                icon: widget.isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                color: widget.isBookmarked ? AppColors.gold : null,
                label: 'Bookmark',
                onPressed: widget.onBookmark ?? () {},
              ),
              const SizedBox(width: AppSpacing.sm),
              _DuaActionButton(
                icon: Icons.share,
                label: 'Share',
                onPressed: () => SharePlus.instance.share(
                  ShareParams(
                    text:
                        '${widget.arabicText}\n\n${widget.translation}\n\n${widget.reference ?? ''}',
                  ),
                ),
              ),
              if (widget.onMemorize != null) ...[
                const SizedBox(width: AppSpacing.sm),
                _DuaActionButton(
                  icon: Icons.psychology,
                  label: 'Memorize',
                  onPressed: widget.onMemorize!,
                ),
              ],
            ],
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1);
  }

  Color get _referenceColor {
    switch (widget.duaReference) {
      case DuaReference.quran:
        return AppColors.gold;
      case DuaReference.hadith:
        return AppColors.info;
      case DuaReference.other:
        return AppColors.secondary;
    }
  }
}

class _DuaActionButton extends StatelessWidget {
  final IconData icon;
  final Color? color;
  final String label;
  final VoidCallback onPressed;

  const _DuaActionButton({
    required this.icon,
    this.color,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                color: (color ?? (isDark ? Colors.white : Colors.black))
                    .withOpacity(0.06),
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Icon(
                icon,
                size: 20,
                color: color ?? (isDark ? Colors.white70 : Colors.black54),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: AppTypography.caption.copyWith(
                fontSize: 10,
                color: isDark ? Colors.white54 : Colors.black45,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

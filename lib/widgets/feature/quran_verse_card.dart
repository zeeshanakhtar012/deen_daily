import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:share_plus/share_plus.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/color_constants.dart';
import '../../themes/app_typography.dart';
import '../common/glass_card.dart';
import '../common/arabic_text.dart';

class QuranVerseCard extends StatelessWidget {
  final String arabicText;
  final String translation;
  final String surahName;
  final int verseNumber;
  final bool showBookmark;
  final bool showShare;
  final bool isBookmarked;
  final VoidCallback? onBookmark;
  final VoidCallback? onPlayAudio;

  const QuranVerseCard({
    super.key,
    required this.arabicText,
    required this.translation,
    required this.surahName,
    required this.verseNumber,
    this.showBookmark = true,
    this.showShare = true,
    this.isBookmarked = false,
    this.onBookmark,
    this.onPlayAudio,
  });

  @override
  Widget build(BuildContext context) {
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
              arabicText,
              style: AppTypography.arabicLarge.copyWith(
                color: AppColors.gold,
                height: 2.2,
              ),
              useGoldenGlow: true,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            translation,
            style: AppTypography.body2.copyWith(
              fontStyle: FontStyle.italic,
              color: Colors.grey[600],
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppRadius.full),
            ),
            child: Text(
              '$surahName · $verseNumber',
              style: AppTypography.caption.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          if (showBookmark || showShare || onPlayAudio != null)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (onPlayAudio != null)
                  _ActionButton(
                    icon: Icons.play_circle_fill,
                    color: AppColors.primary,
                    onPressed: onPlayAudio!,
                  ),
                if (onPlayAudio != null && (showBookmark || showShare))
                  const SizedBox(width: AppSpacing.sm),
                if (showBookmark)
                  _ActionButton(
                    icon: isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                    color: isBookmarked ? AppColors.gold : null,
                    onPressed: onBookmark ?? () {},
                  ),
                if (showBookmark && showShare)
                  const SizedBox(width: AppSpacing.sm),
                if (showShare)
                  _ActionButton(
                    icon: Icons.share,
                    onPressed: () => SharePlus.instance.share(
                      ShareParams(
                        text: '$arabicText\n\n$translation\n\n$surahName · $verseNumber',
                      ),
                    ),
                  ),
              ],
            ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1);
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final Color? color;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.icon,
    this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppRadius.full),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.sm),
          decoration: BoxDecoration(
            color: (color ?? (isDark ? Colors.white : Colors.black))
                .withOpacity(0.06),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: 20,
            color: color ?? (isDark ? Colors.white70 : Colors.black54),
          ),
        ),
      ),
    );
  }
}

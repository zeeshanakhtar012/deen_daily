import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:share_plus/share_plus.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/color_constants.dart';
import '../../themes/app_typography.dart';
import '../common/glass_card.dart';
import '../common/arabic_text.dart';

enum HadithGrade { sahih, hasan, daif }

class HadithCard extends StatelessWidget {
  final String arabicText;
  final String translation;
  final String? chainOfNarrators;
  final HadithGrade grade;
  final String book;
  final String number;
  final bool isBookmarked;
  final VoidCallback? onBookmark;

  const HadithCard({
    super.key,
    required this.arabicText,
    required this.translation,
    this.chainOfNarrators,
    this.grade = HadithGrade.sahih,
    required this.book,
    required this.number,
    this.isBookmarked = false,
    this.onBookmark,
  });

  Color get _gradeColor {
    switch (grade) {
      case HadithGrade.sahih:
        return AppColors.success;
      case HadithGrade.hasan:
        return AppColors.info;
      case HadithGrade.daif:
        return AppColors.warning;
    }
  }

  String get _gradeLabel {
    switch (grade) {
      case HadithGrade.sahih:
        return 'Sahih';
      case HadithGrade.hasan:
        return 'Hasan';
      case HadithGrade.daif:
        return 'Daif';
    }
  }

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ArabicText(
            arabicText,
            style: AppTypography.arabicMedium.copyWith(height: 2.0),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            translation,
            style: AppTypography.body1.copyWith(
              color: Colors.grey[600],
              height: 1.6,
            ),
          ),
          if (chainOfNarrators != null && chainOfNarrators!.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            ExpansionTile(
              title: Text(
                'Chain of Narrators',
                style: AppTypography.caption.copyWith(
                  color: Colors.grey[500],
                  fontWeight: FontWeight.w500,
                ),
              ),
              childrenPadding: const EdgeInsets.only(bottom: AppSpacing.sm),
              children: [
                Text(
                  chainOfNarrators!,
                  style: AppTypography.body2.copyWith(
                    color: Colors.grey[500],
                    fontStyle: FontStyle.italic,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: _gradeColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(AppRadius.full),
                ),
                child: Text(
                  _gradeLabel,
                  style: AppTypography.caption.copyWith(
                    color: _gradeColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                '$book · $number',
                style: AppTypography.caption.copyWith(
                  color: Colors.grey[500],
                ),
              ),
              const Spacer(),
              if (onBookmark != null)
                _HadithActionButton(
                  icon: isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                  color: isBookmarked ? AppColors.gold : null,
                  onPressed: onBookmark!,
                ),
              const SizedBox(width: AppSpacing.xs),
              _HadithActionButton(
                icon: Icons.share,
                onPressed: () => SharePlus.instance.share(
                  ShareParams(
                    text: '$arabicText\n\n$translation\n\n$book · $number',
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

class _HadithActionButton extends StatelessWidget {
  final IconData icon;
  final Color? color;
  final VoidCallback onPressed;

  const _HadithActionButton({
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
          padding: const EdgeInsets.all(AppSpacing.xs + 2),
          decoration: BoxDecoration(
            color: (color ?? (isDark ? Colors.white : Colors.black))
                .withOpacity(0.06),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: 18,
            color: color ?? (isDark ? Colors.white70 : Colors.black54),
          ),
        ),
      ),
    );
  }
}

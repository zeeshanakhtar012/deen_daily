import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/color_constants.dart';
import '../../themes/app_typography.dart';
import '../common/glass_card.dart';

class GoalProgressCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final double progress;
  final DateTime? dueDate;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final VoidCallback? onTap;

  const GoalProgressCard({
    super.key,
    required this.icon,
    required this.title,
    required this.progress,
    this.dueDate,
    this.onEdit,
    this.onDelete,
    this.onTap,
  });

  @override
  State<GoalProgressCard> createState() => _GoalProgressCardState();
}

class _GoalProgressCardState extends State<GoalProgressCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _progressController;
  late Animation<double> _progressAnimation;
  late AnimationController _checkmarkController;
  bool _showCheckmark = false;

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      vsync: this,
      duration: 1500.ms,
    );
    _progressAnimation = Tween<double>(begin: 0, end: widget.progress).animate(
      CurvedAnimation(
        parent: _progressController,
        curve: Curves.easeOutCubic,
      ),
    );
    _checkmarkController = AnimationController(
      vsync: this,
      duration: 600.ms,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _progressController.forward();
    });
  }

  @override
  void didUpdateWidget(GoalProgressCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.progress != widget.progress) {
      _progressController.reset();
      _progressAnimation = Tween<double>(begin: 0, end: widget.progress).animate(
        CurvedAnimation(
          parent: _progressController,
          curve: Curves.easeOutCubic,
        ),
      );
      _progressController.forward();
    }
  }

  @override
  void dispose() {
    _progressController.dispose();
    _checkmarkController.dispose();
    super.dispose();
  }

  String get _dueDateText {
    if (widget.dueDate == null) return '';
    final now = DateTime.now();
    final diff = widget.dueDate!.difference(now);
    if (diff.isNegative) return 'Overdue';
    if (diff.inDays == 0) return 'Due today';
    if (diff.inDays == 1) return 'Due tomorrow';
    return '${diff.inDays} days left';
  }

  Color get _dueDateColor {
    if (widget.dueDate == null) return Colors.transparent;
    final now = DateTime.now();
    final diff = widget.dueDate!.difference(now);
    if (diff.isNegative) return AppColors.error;
    if (diff.inDays <= 3) return AppColors.warning;
    return AppColors.success;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isComplete = widget.progress >= 1.0;

    return GlassCard(
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: (isComplete ? AppColors.success : AppColors.primary)
                      .withOpacity(0.12),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: isComplete && _showCheckmark
                    ? ScaleTransition(
                        scale: _checkmarkController,
                        child: const Icon(
                          Icons.check_circle,
                          color: AppColors.success,
                          size: 28,
                        ),
                      )
                    : Icon(
                        widget.icon,
                        color: isComplete
                            ? AppColors.success
                            : AppColors.primary,
                        size: 24,
                      ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.title,
                      style: AppTypography.body1.copyWith(
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    AnimatedBuilder(
                      animation: _progressAnimation,
                      builder: (context, _) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(AppRadius.full),
                          child: LinearProgressIndicator(
                            value: _progressAnimation.value,
                            backgroundColor: (isDark ? Colors.white : Colors.black)
                                .withOpacity(0.08),
                            color: isComplete
                                ? AppColors.success
                                : AppColors.primary,
                            minHeight: 6,
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Row(
                      children: [
                        Text(
                          '${(widget.progress * 100).toInt()}%',
                          style: AppTypography.caption.copyWith(
                            color: isComplete
                                ? AppColors.success
                                : AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (widget.dueDate != null) ...[
                          const SizedBox(width: AppSpacing.sm),
                          Text(
                            _dueDateText,
                            style: AppTypography.caption.copyWith(
                              color: _dueDateColor,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              if (widget.onEdit != null || widget.onDelete != null)
                PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'edit') widget.onEdit?.call();
                    if (value == 'delete') widget.onDelete?.call();
                  },
                  itemBuilder: (context) => [
                    if (widget.onEdit != null)
                      const PopupMenuItem(
                        value: 'edit',
                        child: Row(
                          children: [
                            Icon(Icons.edit, size: 18),
                            SizedBox(width: AppSpacing.sm),
                            Text('Edit'),
                          ],
                        ),
                      ),
                    if (widget.onDelete != null)
                      PopupMenuItem(
                        value: 'delete',
                        child: const Row(
                          children: [
                            Icon(Icons.delete, size: 18, color: AppColors.error),
                            SizedBox(width: AppSpacing.sm),
                            Text('Delete'),
                          ],
                        ),
                      ),
                  ],
                  icon: Icon(
                    Icons.more_vert,
                    color: isDark ? Colors.white54 : Colors.black38,
                  ),
                ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.1);
  }
}

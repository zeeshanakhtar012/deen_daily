import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../themes/app_typography.dart';
import '../../core/constants/color_constants.dart';

class ArabicText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign textAlign;
  final bool useGoldenGlow;

  const ArabicText(
    this.text, {
    super.key,
    this.style,
    this.textAlign = TextAlign.center,
    this.useGoldenGlow = false,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      textDirection: TextDirection.rtl,
      style: (style ?? AppTypography.arabicMedium).copyWith(
        shadows: useGoldenGlow
            ? [
                Shadow(
                  color: AppColors.gold.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 0),
                ),
              ]
            : null,
      ),
    );
  }
}

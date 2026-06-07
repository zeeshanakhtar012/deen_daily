import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTypography {
  // English - Use Poppins (headings) + Inter (body)
  static TextStyle h1 = GoogleFonts.poppins(
    fontSize: 32.sp,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
  );

  static TextStyle h2 = GoogleFonts.poppins(
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
  );

  static TextStyle h3 = GoogleFonts.poppins(
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
  );

  static TextStyle body1 = GoogleFonts.inter(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    height: 1.6,
  );

  static TextStyle body2 = GoogleFonts.inter(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static TextStyle caption = GoogleFonts.inter(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
  );

  static TextStyle button = GoogleFonts.poppins(
    fontSize: 15.sp,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.3,
  );

  // Arabic - Use Noto Naskh Arabic
  static TextStyle arabicLarge = GoogleFonts.notoNaskhArabic(
    fontSize: 28.sp,
    fontWeight: FontWeight.w700,
    height: 2.0,
  );

  static TextStyle arabicMedium = GoogleFonts.notoNaskhArabic(
    fontSize: 22.sp,
    fontWeight: FontWeight.w500,
    height: 1.8,
  );

  static TextStyle arabicSmall = GoogleFonts.notoNaskhArabic(
    fontSize: 18.sp,
    fontWeight: FontWeight.w400,
    height: 1.8,
  );
}

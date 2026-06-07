import 'package:flutter/material.dart';

class AppColors {
  // Primary Brand
  static const Color primary = Color(0xFF0E9F6E);
  static const Color primaryDark = Color(0xFF047857);
  static const Color primaryLight = Color(0xFF34D399);
  static const Color primarySurface = Color(0xFFECFDF5);

  // Secondary
  static const Color secondary = Color(0xFF0F172A);
  static const Color secondaryLight = Color(0xFF1E293B);

  // Gold Accent (for premium elements, Quran, achievements)
  static const Color gold = Color(0xFFD4AF37);
  static const Color goldLight = Color(0xFFF5E070);
  static const Color goldDark = Color(0xFFB8860B);

  // Backgrounds
  static const Color lightBg = Color(0xFFF8FAFC);
  static const Color darkBg = Color(0xFF0B1120);
  static const Color darkCard = Color(0xFF131E2E);
  static const Color darkSurface = Color(0xFF1A2740);

  // Prayer Colors (each prayer has unique color)
  static const Color fajrColor = Color(0xFF6366F1);   // Indigo
  static const Color dhuhrColor = Color(0xFF0E9F6E);  // Green
  static const Color asrColor = Color(0xFFF59E0B);    // Amber
  static const Color maghribColor = Color(0xFFEC4899); // Pink
  static const Color ishaColor = Color(0xFF8B5CF6);   // Purple

  // Semantic
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF0E9F6E), Color(0xFF047857)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFFD4AF37), Color(0xFFF5E070), Color(0xFFB8860B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkGradient = LinearGradient(
    colors: [Color(0xFF0B1120), Color(0xFF131E2E)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient fajrGradient = LinearGradient(
    colors: [Color(0xFF1E1B4B), Color(0xFF312E81), Color(0xFF4338CA)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient dhuhrGradient = LinearGradient(
    colors: [Color(0xFF064E3B), Color(0xFF065F46), Color(0xFF047857)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient asrGradient = LinearGradient(
    colors: [Color(0xFF78350F), Color(0xFF92400E), Color(0xFFB45309)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient maghribGradient = LinearGradient(
    colors: [Color(0xFF831843), Color(0xFF9D174D), Color(0xFFBE185D)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient ishaGradient = LinearGradient(
    colors: [Color(0xFF2E1065), Color(0xFF3B0764), Color(0xFF4C1D95)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Ramadan Special
  static const LinearGradient ramadanGradient = LinearGradient(
    colors: [Color(0xFF1A0A00), Color(0xFF3D1505), Color(0xFF6B2D0F)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

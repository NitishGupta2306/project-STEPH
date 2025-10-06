import 'package:flutter/material.dart';

/// STEPH App Colors - Design System
/// Based on the React implementation with gradient purple-pink theme
class AppColors {
  AppColors._(); // Private constructor to prevent instantiation

  // Primary Gradient Colors
  static const Color primaryPurple = Color(0xFF8B5CF6); // Purple-500
  static const Color primaryPink = Color(0xFFEC4899); // Pink-500
  static const Color primaryIndigo = Color(0xFF6366F1); // Indigo-500

  // Priority Colors
  static const Color highPriority = Color(0xFFEF4444); // Red-500
  static const Color mediumPriority = Color(0xFFF59E0B); // Amber-500
  static const Color lowPriority = Color(0xFF10B981); // Emerald-500

  // Neutrals
  static const Color backgroundWhite = Color(0xFFFFFFFF);
  static const Color backgroundGray = Color(0xFFF9FAFB); // Gray-50
  static const Color surfaceWhite = Color(0xFFFFFFFF);

  // Text Colors
  static const Color textPrimary = Color(0xFF111827); // Gray-900
  static const Color textSecondary = Color(0xFF6B7280); // Gray-500
  static const Color textTertiary = Color(0xFF9CA3AF); // Gray-400
  static const Color textWhite = Color(0xFFFFFFFF);

  // Border Colors
  static const Color border = Color(0xFFE5E7EB); // Gray-200
  static const Color borderLight = Color(0xFFF3F4F6); // Gray-100

  // Semantic Colors
  static const Color success = Color(0xFF10B981); // Emerald-500
  static const Color error = Color(0xFFEF4444); // Red-500
  static const Color warning = Color(0xFFF59E0B); // Amber-500
  static const Color info = Color(0xFF3B82F6); // Blue-500

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryPurple, primaryPink],
  );

  static const LinearGradient headerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryPurple, primaryPink],
  );

  static const LinearGradient buttonGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [primaryPurple, primaryPink],
  );

  // Background gradient mesh (subtle)
  static const LinearGradient backgroundMesh = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0x148B5CF6), // Purple with 8% opacity
      Color(0x00FFFFFF),
      Color(0x14EC4899), // Pink with 8% opacity
    ],
    stops: [0.0, 0.5, 1.0],
  );

  // Shadow Colors
  static Color shadowPurple = primaryPurple.withOpacity(0.4);
  static Color shadowPink = primaryPink.withOpacity(0.3);
  static Color shadowLight = Colors.black.withOpacity(0.04);
  static Color shadowMedium = Colors.black.withOpacity(0.08);

  // Priority with opacity (for dots and glows)
  static Color highPriorityWithOpacity(double opacity) =>
      highPriority.withOpacity(opacity);
  static Color mediumPriorityWithOpacity(double opacity) =>
      mediumPriority.withOpacity(opacity);
  static Color lowPriorityWithOpacity(double opacity) =>
      lowPriority.withOpacity(opacity);

  // White with opacity
  static Color whiteWithOpacity(double opacity) =>
      textWhite.withOpacity(opacity);
}

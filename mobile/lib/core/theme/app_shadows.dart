import 'package:flutter/material.dart';
import 'app_colors.dart';

/// STEPH App Shadows - Design System
class AppShadows {
  AppShadows._();

  // Elevation shadows (subtle, Material Design inspired)
  static List<BoxShadow> get elevation1 => [
    BoxShadow(
      color: Colors.black.withOpacity(0.04),
      blurRadius: 3,
      offset: const Offset(0, 1),
    ),
  ];

  static List<BoxShadow> get elevation2 => [
    BoxShadow(
      color: Colors.black.withOpacity(0.06),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
    BoxShadow(
      color: Colors.black.withOpacity(0.04),
      blurRadius: 3,
      offset: const Offset(0, 1),
    ),
  ];

  static List<BoxShadow> get elevation3 => [
    BoxShadow(
      color: Colors.black.withOpacity(0.1),
      blurRadius: 15,
      offset: const Offset(0, 10),
    ),
    BoxShadow(
      color: Colors.black.withOpacity(0.05),
      blurRadius: 6,
      offset: const Offset(0, 4),
    ),
  ];

  // Colored shadows (for special elements)
  static List<BoxShadow> get purpleShadow => [
    BoxShadow(
      color: AppColors.primaryPurple.withOpacity(0.15),
      blurRadius: 30,
      offset: const Offset(0, 10),
    ),
    BoxShadow(
      color: AppColors.primaryPink.withOpacity(0.1),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> get fabShadow => [
    BoxShadow(
      color: AppColors.primaryPurple.withOpacity(0.4),
      blurRadius: 24,
      offset: const Offset(0, 8),
    ),
    BoxShadow(
      color: AppColors.primaryPink.withOpacity(0.3),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> get cardShadow => [
    BoxShadow(
      color: Colors.black.withOpacity(0.04),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
    BoxShadow(
      color: Colors.black.withOpacity(0.06),
      blurRadius: 3,
      offset: const Offset(0, 1),
    ),
  ];

  static List<BoxShadow> get cardShadowCompleted => [
    BoxShadow(
      color: AppColors.primaryPurple.withOpacity(0.08),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
    BoxShadow(
      color: AppColors.primaryPurple.withOpacity(0.12),
      blurRadius: 3,
      offset: const Offset(0, 1),
    ),
  ];

  static List<BoxShadow> get chatInputShadow => [
    BoxShadow(
      color: Colors.black.withOpacity(0.08),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> chatInputShadowActive(bool isActive) => [
    BoxShadow(
      color: isActive
          ? AppColors.primaryPurple.withOpacity(0.2)
          : Colors.black.withOpacity(0.08),
      blurRadius: isActive ? 24 : 12,
      offset: Offset(0, isActive ? 8 : 4),
    ),
    if (isActive)
      BoxShadow(
        color: AppColors.primaryPink.withOpacity(0.15),
        blurRadius: 12,
        offset: const Offset(0, 4),
      ),
  ];
}

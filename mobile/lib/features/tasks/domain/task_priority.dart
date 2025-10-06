import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

/// Task Priority Enum
enum TaskPriority {
  high,
  medium,
  low;

  /// Get display name
  String get displayName {
    switch (this) {
      case TaskPriority.high:
        return 'High';
      case TaskPriority.medium:
        return 'Medium';
      case TaskPriority.low:
        return 'Low';
    }
  }

  /// Get color for priority
  Color get color {
    switch (this) {
      case TaskPriority.high:
        return AppColors.highPriority;
      case TaskPriority.medium:
        return AppColors.mediumPriority;
      case TaskPriority.low:
        return AppColors.lowPriority;
    }
  }

  /// Get opacity for priority (for visual hierarchy)
  double get opacity {
    switch (this) {
      case TaskPriority.high:
        return 1.0;
      case TaskPriority.medium:
        return 0.6;
      case TaskPriority.low:
        return 0.3;
    }
  }

  /// Get dot size for priority
  double get dotSize {
    switch (this) {
      case TaskPriority.high:
        return 16.0;
      case TaskPriority.medium:
        return 14.0;
      case TaskPriority.low:
        return 12.0;
    }
  }

  /// Get glow color with opacity for animations
  Color get glowColor {
    switch (this) {
      case TaskPriority.high:
        return AppColors.primaryPurple.withOpacity(0.4);
      case TaskPriority.medium:
        return AppColors.primaryPurple.withOpacity(0.3);
      case TaskPriority.low:
        return AppColors.primaryPurple.withOpacity(0.2);
    }
  }

  /// Should this priority pulse? (animation)
  bool get shouldPulse => this == TaskPriority.high;

  /// Get pulse duration for animation
  Duration get pulseDuration {
    switch (this) {
      case TaskPriority.high:
        return const Duration(milliseconds: 1500);
      case TaskPriority.medium:
        return const Duration(milliseconds: 3000);
      case TaskPriority.low:
        return const Duration(milliseconds: 3000);
    }
  }
}

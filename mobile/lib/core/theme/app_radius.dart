import 'package:flutter/material.dart';

/// STEPH App Border Radius - Design System
class AppRadius {
  AppRadius._();

  // Border radius values
  static const double small = 8.0; // Buttons, inputs
  static const double medium = 12.0; // Small cards
  static const double large = 16.0; // Task cards
  static const double xlarge = 20.0; // Suggestion card
  static const double xxlarge = 24.0; // Chat input
  static const double xxxlarge = 32.0; // Header bottom radius
  static const double full = 9999.0; // Pills, circular elements

  // BorderRadius objects (for convenience)
  static BorderRadius get smallRadius => BorderRadius.circular(small);
  static BorderRadius get mediumRadius => BorderRadius.circular(medium);
  static BorderRadius get largeRadius => BorderRadius.circular(large);
  static BorderRadius get xlargeRadius => BorderRadius.circular(xlarge);
  static BorderRadius get xxlargeRadius => BorderRadius.circular(xxlarge);
  static BorderRadius get xxxlargeRadius => BorderRadius.circular(xxxlarge);
  static BorderRadius get fullRadius => BorderRadius.circular(full);
}

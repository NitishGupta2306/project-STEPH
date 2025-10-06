/// STEPH App Spacing - Design System
/// 8px base grid system (matching React design)
class AppSpacing {
  AppSpacing._();

  // Base spacing unit (8px)
  static const double base = 8.0;

  // Spacing scale
  static const double xs = 4.0; // 0.5 * base
  static const double sm = 8.0; // 1 * base
  static const double md = 16.0; // 2 * base
  static const double lg = 24.0; // 3 * base
  static const double xl = 32.0; // 4 * base
  static const double xxl = 48.0; // 6 * base

  // Specific use cases
  static const double cardPadding = md; // 16px
  static const double screenPadding = lg; // 24px
  static const double sectionSpacing = xl; // 32px
  static const double itemSpacing = 12.0; // Custom for task cards

  // Touch targets (accessibility)
  static const double minTouchTarget = 48.0;
  static const double fabSize = 72.0; // Large FAB for voice input
  static const double checkboxSize = 28.0;
  static const double priorityDotSize = 16.0;
}

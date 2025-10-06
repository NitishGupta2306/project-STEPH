import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// STEPH App Typography - Design System
/// Using Inter font family (matching React design)
class AppTypography {
  AppTypography._();

  // Base font family
  static TextStyle get _baseTextStyle => GoogleFonts.inter();

  // Headline Large (32px, Bold) - For main titles
  static TextStyle get headlineLarge => _baseTextStyle.copyWith(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 1.2,
    color: AppColors.textPrimary,
  );

  // Headline Medium (28px, SemiBold) - For screen titles
  static TextStyle get headlineMedium => _baseTextStyle.copyWith(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: AppColors.textPrimary,
  );

  // Title Large (24px, SemiBold) - For section headers
  static TextStyle get titleLarge => _baseTextStyle.copyWith(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: AppColors.textPrimary,
  );

  // Title Medium (22px, SemiBold) - For card titles
  static TextStyle get titleMedium => _baseTextStyle.copyWith(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: AppColors.textPrimary,
  );

  // Title Small (20px, Bold) - For suggested tasks
  static TextStyle get titleSmall => _baseTextStyle.copyWith(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: 1.4,
    color: AppColors.textPrimary,
  );

  // Body Large (17px, Medium) - For task text
  static TextStyle get bodyLarge => _baseTextStyle.copyWith(
    fontSize: 17,
    fontWeight: FontWeight.w500,
    height: 1.5,
    color: AppColors.textPrimary,
  );

  // Body Medium (16px, SemiBold) - For emphasized body text
  static TextStyle get bodyMedium => _baseTextStyle.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.5,
    color: AppColors.textPrimary,
  );

  // Body Regular (16px, Regular) - For general text
  static TextStyle get bodyRegular => _baseTextStyle.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.textPrimary,
  );

  // Label Large (14px, Medium) - For buttons
  static TextStyle get labelLarge => _baseTextStyle.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.4,
    color: AppColors.textPrimary,
  );

  // Label Medium (14px, Regular) - For secondary labels
  static TextStyle get labelMedium => _baseTextStyle.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: AppColors.textSecondary,
  );

  // Label Small (12px, Medium) - For captions
  static TextStyle get labelSmall => _baseTextStyle.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.3,
    color: AppColors.textTertiary,
  );

  // Caption (13px, SemiBold) - For badges
  static TextStyle get caption => _baseTextStyle.copyWith(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    height: 1.2,
    color: AppColors.textWhite,
  );

  // Special: Gradient Text (for headings)
  static TextStyle headlineGradient({required double fontSize}) =>
      _baseTextStyle.copyWith(
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        height: 1.2,
        foreground: Paint()
          ..shader = AppColors.primaryGradient.createShader(
            const Rect.fromLTWH(0, 0, 200, 70),
          ),
      );

  // Special: White text variants (for header)
  static TextStyle get headlineWhite => headlineLarge.copyWith(
    color: AppColors.textWhite,
    shadows: [Shadow(color: AppColors.whiteWithOpacity(0.3), blurRadius: 20)],
  );

  static TextStyle get bodyWhite =>
      bodyRegular.copyWith(color: AppColors.whiteWithOpacity(0.8));

  static TextStyle get labelWhite =>
      labelLarge.copyWith(color: AppColors.textWhite);

  static TextStyle get captionWhite =>
      labelSmall.copyWith(color: AppColors.whiteWithOpacity(0.9));
}

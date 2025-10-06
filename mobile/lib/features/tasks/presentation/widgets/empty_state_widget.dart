import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/app_spacing.dart';

/// Empty State Widget - Shown when no tasks exist
class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xxl * 2,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Animated microphone emoji with floating sparkles
          Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              // Main emoji
              const Text('🎤', style: TextStyle(fontSize: 80))
                  .animate(onPlay: (controller) => controller.repeat())
                  .rotate(
                    begin: 0,
                    end: 10 * 3.14159 / 180, // 10 degrees
                    duration: 3000.ms,
                    curve: Curves.easeInOut,
                  )
                  .then()
                  .rotate(
                    begin: 10 * 3.14159 / 180,
                    end: -10 * 3.14159 / 180, // -10 degrees
                    duration: 3000.ms,
                    curve: Curves.easeInOut,
                  )
                  .then()
                  .rotate(
                    begin: -10 * 3.14159 / 180,
                    end: 0,
                    duration: 3000.ms,
                    curve: Curves.easeInOut,
                  ),

              // Floating sparkles
              ..._buildFloatingSparkles(),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),

          // Main message with gradient text
          ShaderMask(
                shaderCallback: (bounds) =>
                    AppColors.primaryGradient.createShader(bounds),
                child: Text(
                  "You're all caught up! 🎉",
                  style: AppTypography.headlineMedium.copyWith(
                    color: AppColors.textWhite,
                  ),
                  textAlign: TextAlign.center,
                ),
              )
              .animate()
              .fadeIn(duration: 600.ms, delay: 300.ms)
              .slideY(begin: 0.2, end: 0, duration: 600.ms, delay: 300.ms),
          const SizedBox(height: AppSpacing.sm + 4),

          // Subtext
          RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: AppTypography.bodyRegular.copyWith(
                    color: AppColors.textTertiary,
                    height: 1.6,
                  ),
                  children: [
                    const TextSpan(text: 'Tap the '),
                    TextSpan(
                      text: '✨ magic button ✨',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        foreground: Paint()
                          ..shader = AppColors.primaryGradient.createShader(
                            const Rect.fromLTWH(0, 0, 200, 50),
                          ),
                      ),
                    ),
                    const TextSpan(text: ' below to add a task'),
                  ],
                ),
              )
              .animate()
              .fadeIn(duration: 600.ms, delay: 500.ms)
              .slideY(begin: 0.2, end: 0, duration: 600.ms, delay: 500.ms),
        ],
      ),
    );
  }

  List<Widget> _buildFloatingSparkles() {
    final sparkles = <Widget>[];
    final positions = [
      const Offset(-30, -20),
      const Offset(0, -30),
      const Offset(30, -20),
    ];

    for (int i = 0; i < 3; i++) {
      sparkles.add(
        Positioned(
          left: positions[i].dx + 40,
          top: positions[i].dy + 40,
          child: const Text('✨', style: TextStyle(fontSize: 20))
              .animate(onPlay: (controller) => controller.repeat())
              .fadeIn(duration: 800.ms, delay: (i * 300).ms)
              .scale(
                begin: const Offset(0, 0),
                end: const Offset(1, 1),
                duration: 800.ms,
                delay: (i * 300).ms,
              )
              .moveX(
                begin: 0,
                end: (i - 1) * 10,
                duration: 800.ms,
                delay: (i * 300).ms,
              )
              .moveY(
                begin: 0,
                end: -10 - (i * 5),
                duration: 800.ms,
                delay: (i * 300).ms,
              )
              .then(delay: 1000.ms)
              .fadeOut(duration: 800.ms)
              .scale(
                begin: const Offset(1, 1),
                end: const Offset(0, 0),
                duration: 800.ms,
              ),
        ),
      );
    }

    return sparkles;
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_radius.dart';

/// Header Widget with gradient background and animations
class HeaderWidget extends StatelessWidget {
  final int streakDays;
  final String greeting;

  const HeaderWidget({
    super.key,
    required this.streakDays,
    required this.greeting,
  });

  /// Get time-based greeting
  static String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return "Good morning! ☀️";
    if (hour < 18) return "Good afternoon! 🌤️";
    return "Good evening! 🌙";
  }

  /// Get random motivational message
  static String getMotivationalMessage() {
    final messages = [
      "You got this! 💪",
      "One step at a time! 🚀",
      "Focus mode: ON 🎯",
      "Making progress! ⭐",
    ];
    return messages[DateTime.now().second % messages.length];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.headerGradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(AppRadius.xxxlarge),
          bottomRight: Radius.circular(AppRadius.xxxlarge),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.lg,
            AppSpacing.lg,
            AppSpacing.lg,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Row: Greeting/Logo and Profile Avatar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Greeting and STEPH logo
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(greeting, style: AppTypography.bodyWhite)
                            .animate()
                            .fadeIn(duration: 400.ms)
                            .slideY(begin: -0.3, end: 0, duration: 400.ms),
                        const SizedBox(height: 4),
                        Text('STEPH', style: AppTypography.headlineWhite)
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 100.ms)
                            .slideY(
                              begin: -0.3,
                              end: 0,
                              duration: 400.ms,
                              delay: 100.ms,
                            ),
                      ],
                    ),
                  ),

                  // Profile Avatar
                  _ProfileAvatar()
                      .animate()
                      .scale(
                        begin: const Offset(0, 0),
                        end: const Offset(1, 1),
                        duration: 400.ms,
                        delay: 200.ms,
                        curve: Curves.easeOutBack,
                      )
                      .fadeIn(duration: 400.ms, delay: 200.ms),
                ],
              ),

              const SizedBox(height: AppSpacing.md),

              // Bottom Row: Motivational message and Streak counter
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Motivational message
                  Text(
                        getMotivationalMessage(),
                        style: AppTypography.labelWhite.copyWith(fontSize: 14),
                      )
                      .animate()
                      .fadeIn(duration: 400.ms, delay: 300.ms)
                      .slideX(
                        begin: -0.3,
                        end: 0,
                        duration: 400.ms,
                        delay: 300.ms,
                      ),

                  // Streak counter
                  _StreakBadge(streakDays: streakDays)
                      .animate()
                      .fadeIn(duration: 400.ms, delay: 400.ms)
                      .scale(
                        begin: const Offset(0.8, 0.8),
                        end: const Offset(1, 1),
                        duration: 400.ms,
                        delay: 400.ms,
                        curve: Curves.easeOutBack,
                      ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Profile Avatar Widget
class _ProfileAvatar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primaryPink, AppColors.primaryPurple],
        ),
        borderRadius: AppRadius.fullRadius,
      ),
      padding: const EdgeInsets.all(2),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.backgroundWhite,
          borderRadius: AppRadius.fullRadius,
        ),
        child: const Center(child: Text('👤', style: TextStyle(fontSize: 20))),
      ),
    );
  }
}

/// Streak Badge Widget with flame icon
class _StreakBadge extends StatelessWidget {
  final int streakDays;

  const _StreakBadge({required this.streakDays});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.whiteWithOpacity(0.2),
        borderRadius: AppRadius.fullRadius,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Animated flame icon
          const Icon(LucideIcons.flame, size: 16, color: AppColors.textWhite)
              .animate(onPlay: (controller) => controller.repeat())
              .scale(
                begin: const Offset(1, 1),
                end: const Offset(1.2, 1.2),
                duration: 2000.ms,
                curve: Curves.easeInOut,
              )
              .then()
              .scale(
                begin: const Offset(1.2, 1.2),
                end: const Offset(1, 1),
                duration: 2000.ms,
                curve: Curves.easeInOut,
              ),
          const SizedBox(width: 6),
          Text(
            '$streakDays days',
            style: AppTypography.labelWhite.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

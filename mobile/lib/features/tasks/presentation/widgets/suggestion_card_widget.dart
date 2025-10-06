import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../domain/task.dart';

/// Suggestion Card Widget - Shows recommended task to work on
class SuggestionCardWidget extends StatelessWidget {
  final Task suggestedTask;
  final VoidCallback onAccept;

  const SuggestionCardWidget({
    super.key,
    required this.suggestedTask,
    required this.onAccept,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
          angle: -1 * 3.14159 / 180, // -1 degree tilt
          child:
              Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.backgroundWhite,
                      borderRadius: BorderRadius.circular(AppRadius.xlarge),
                      boxShadow: AppShadows.purpleShadow,
                      border: Border.all(width: 2, color: Colors.transparent),
                      // Gradient border effect
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppRadius.xlarge),
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppColors.primaryPink,
                            AppColors.primaryPurple,
                          ],
                        ),
                      ),
                      padding: const EdgeInsets.all(2), // Border width
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.backgroundWhite,
                          borderRadius: BorderRadius.circular(
                            AppRadius.xlarge - 2,
                          ),
                        ),
                        padding: const EdgeInsets.all(AppSpacing.md + 4),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Header with gradient text
                            Row(
                              children: [
                                ShaderMask(
                                  shaderCallback: (bounds) => AppColors
                                      .primaryGradient
                                      .createShader(bounds),
                                  child: Text(
                                    'Ready to crush it? 💪',
                                    style: AppTypography.bodyMedium.copyWith(
                                      color: AppColors.textWhite,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.sm + 4),

                            // Suggested task text
                            Text(
                              suggestedTask.text,
                              style: AppTypography.titleSmall,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: AppSpacing.sm),

                            // Meta info
                            Text(
                              '${suggestedTask.priority.displayName} priority • Added ${suggestedTask.daysSinceCreated} ${suggestedTask.daysSinceCreated == 1 ? 'day' : 'days'} ago',
                              style: AppTypography.labelSmall.copyWith(
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.md),

                            // CTA Button
                            _GradientButton(
                              onPressed: onAccept,
                              text: "Let's do this!",
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .animate(onPlay: (controller) => controller.repeat())
                  .scale(
                    begin: const Offset(1, 1),
                    end: const Offset(1.02, 1.02),
                    duration: 3000.ms,
                    curve: Curves.easeInOut,
                  )
                  .then()
                  .scale(
                    begin: const Offset(1.02, 1.02),
                    end: const Offset(1, 1),
                    duration: 3000.ms,
                    curve: Curves.easeInOut,
                  ),
        )
        .animate()
        .fadeIn(duration: 500.ms, delay: 500.ms)
        .slideY(begin: 0.3, end: 0, duration: 500.ms, delay: 500.ms);
  }
}

/// Gradient Button Widget
class _GradientButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;

  const _GradientButton({required this.onPressed, required this.text});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: AppRadius.fullRadius,
        child: Ink(
          decoration: BoxDecoration(
            gradient: AppColors.buttonGradient,
            borderRadius: AppRadius.fullRadius,
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryPurple.withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            alignment: Alignment.center,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  text,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.textWhite,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                      LucideIcons.sparkles,
                      size: 16,
                      color: AppColors.textWhite,
                    )
                    .animate(onPlay: (controller) => controller.repeat())
                    .slideX(
                      begin: 0,
                      end: 0.3,
                      duration: 2000.ms,
                      curve: Curves.easeInOut,
                    )
                    .then()
                    .slideX(
                      begin: 0.3,
                      end: 0,
                      duration: 2000.ms,
                      curve: Curves.easeInOut,
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

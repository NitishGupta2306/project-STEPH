import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../domain/task.dart';

/// Task Card Widget with swipe gestures and animations
class TaskCardWidget extends StatefulWidget {
  final Task task;
  final int index;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const TaskCardWidget({
    super.key,
    required this.task,
    required this.index,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  State<TaskCardWidget> createState() => _TaskCardWidgetState();
}

class _TaskCardWidgetState extends State<TaskCardWidget> {
  double _dragOffset = 0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragUpdate: (details) {
        setState(() {
          _dragOffset += details.delta.dx;
        });
      },
      onHorizontalDragEnd: (details) {
        if (_dragOffset > 100) {
          // Swipe right: Complete task
          widget.onToggle();
        } else if (_dragOffset < -100) {
          // Swipe left: Delete task
          widget.onDelete();
        }
        setState(() {
          _dragOffset = 0;
        });
      },
      onTap: () {
        // TODO: Navigate to task detail screen
      },
      child: Transform.translate(
        offset: Offset(_dragOffset * 0.2, 0), // Elastic drag effect
        child:
            Container(
                  margin: const EdgeInsets.only(bottom: AppSpacing.itemSpacing),
                  decoration: BoxDecoration(
                    color: AppColors.backgroundWhite,
                    borderRadius: AppRadius.largeRadius,
                    boxShadow: widget.task.completed
                        ? AppShadows.cardShadowCompleted
                        : AppShadows.cardShadow,
                    border: Border(
                      left: BorderSide(
                        color: widget.task.priority.color.withOpacity(
                          widget.task.priority.opacity,
                        ),
                        width: 4,
                      ),
                    ),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {
                        // TODO: Navigate to task detail
                      },
                      borderRadius: AppRadius.largeRadius,
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.cardPadding),
                        child: Row(
                          children: [
                            // Custom Checkbox
                            _CustomCheckbox(
                              isChecked: widget.task.completed,
                              onTap: widget.onToggle,
                            ),
                            const SizedBox(width: AppSpacing.sm + 4),

                            // Priority Dot
                            _PriorityDot(priority: widget.task.priority),
                            const SizedBox(width: AppSpacing.sm + 4),

                            // Task Text
                            Expanded(
                              child: _TaskText(
                                text: widget.task.text,
                                isCompleted: widget.task.completed,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
                .animate()
                .fadeIn(duration: 400.ms, delay: (widget.index * 50).ms)
                .slideY(
                  begin: 0.3,
                  end: 0,
                  duration: 400.ms,
                  delay: (widget.index * 50).ms,
                  curve: Curves.easeOutCubic,
                ),
      ),
    );
  }
}

/// Custom Checkbox Widget
class _CustomCheckbox extends StatelessWidget {
  final bool isChecked;
  final VoidCallback onTap;

  const _CustomCheckbox({required this.isChecked, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        width: AppSpacing.checkboxSize,
        height: AppSpacing.checkboxSize,
        decoration: BoxDecoration(
          gradient: isChecked ? AppColors.primaryGradient : null,
          color: isChecked ? null : Colors.transparent,
          border: isChecked
              ? null
              : Border.all(color: AppColors.border, width: 2),
          borderRadius: BorderRadius.circular(AppRadius.small),
        ),
        child: isChecked
            ? const Icon(
                    LucideIcons.check,
                    size: 16,
                    color: AppColors.textWhite,
                  )
                  .animate()
                  .scale(
                    begin: const Offset(0, 0),
                    end: const Offset(1, 1),
                    duration: 300.ms,
                    curve: Curves.elasticOut,
                  )
                  .rotate(begin: -180 * 3.14159 / 180, end: 0, duration: 300.ms)
            : null,
      ),
    );
  }
}

/// Priority Dot Widget with pulsing animation
class _PriorityDot extends StatelessWidget {
  final dynamic priority; // TaskPriority

  const _PriorityDot({required this.priority});

  @override
  Widget build(BuildContext context) {
    final shouldPulse = priority.shouldPulse;

    return Container(
          width: priority.dotSize,
          height: priority.dotSize,
          decoration: BoxDecoration(
            color: priority.color.withOpacity(priority.opacity),
            shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: priority.glowColor, blurRadius: 8)],
          ),
        )
        .animate(
          onPlay: (controller) => shouldPulse ? controller.repeat() : null,
        )
        .scale(
          begin: const Offset(1, 1),
          end: Offset(shouldPulse ? 1.1 : 1, shouldPulse ? 1.1 : 1),
          duration: priority.pulseDuration,
        )
        .then()
        .scale(
          begin: Offset(shouldPulse ? 1.1 : 1, shouldPulse ? 1.1 : 1),
          end: const Offset(1, 1),
          duration: priority.pulseDuration,
        );
  }
}

/// Task Text with strikethrough animation
class _TaskText extends StatelessWidget {
  final String text;
  final bool isCompleted;

  const _TaskText({required this.text, required this.isCompleted});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Text(
          text,
          style: AppTypography.bodyLarge.copyWith(
            color: isCompleted ? AppColors.textTertiary : AppColors.textPrimary,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        if (isCompleted)
          Positioned.fill(
            child: Align(
              alignment: Alignment.centerLeft,
              child:
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: 2,
                    color: AppColors.textTertiary,
                  ).animate().scaleX(
                    begin: 0,
                    end: 1,
                    duration: 300.ms,
                    alignment: Alignment.centerLeft,
                  ),
            ),
          ),
      ],
    );
  }
}

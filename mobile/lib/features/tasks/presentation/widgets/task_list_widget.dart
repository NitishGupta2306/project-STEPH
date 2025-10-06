import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_radius.dart';
import '../../domain/task.dart';
import 'task_card_widget.dart';

/// Task List Widget - Displays active and completed tasks
class TaskListWidget extends StatelessWidget {
  final List<Task> activeTasks;
  final List<Task> completedTasks;
  final Function(String) onToggle;
  final Function(String) onDelete;

  const TaskListWidget({
    super.key,
    required this.activeTasks,
    required this.completedTasks,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.lg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with task count badge
          Row(
            children: [
              Text('Your Tasks', style: AppTypography.titleLarge),
              if (activeTasks.isNotEmpty) ...[
                const SizedBox(width: AppSpacing.sm),
                _TaskCountBadge(count: activeTasks.length).animate().scale(
                  begin: const Offset(0, 0),
                  end: const Offset(1, 1),
                  duration: 400.ms,
                  delay: 200.ms,
                  curve: Curves.elasticOut,
                ),
              ],
            ],
          ),
          const SizedBox(height: AppSpacing.md),

          // Active Tasks
          ...activeTasks.asMap().entries.map((entry) {
            final index = entry.key;
            final task = entry.value;
            return TaskCardWidget(
              key: ValueKey(task.id),
              task: task,
              index: index,
              onToggle: () => onToggle(task.id),
              onDelete: () => onDelete(task.id),
            );
          }),

          // Completed Tasks Section
          if (completedTasks.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.lg),
            _CompletedTasksSection(
              completedTasks: completedTasks,
              onToggle: onToggle,
              onDelete: onDelete,
            ),
          ],
        ],
      ),
    );
  }
}

/// Task Count Badge
class _TaskCountBadge extends StatelessWidget {
  final int count;

  const _TaskCountBadge({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: AppRadius.fullRadius,
      ),
      child: Text(
        count.toString(),
        style: AppTypography.caption.copyWith(fontSize: 13),
      ),
    );
  }
}

/// Completed Tasks Section
class _CompletedTasksSection extends StatelessWidget {
  final List<Task> completedTasks;
  final Function(String) onToggle;
  final Function(String) onDelete;

  const _CompletedTasksSection({
    required this.completedTasks,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
              'Completed ✨',
              style: AppTypography.labelMedium.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            )
            .animate()
            .fadeIn(duration: 500.ms, delay: 500.ms)
            .slideY(begin: 0.2, end: 0, duration: 500.ms, delay: 500.ms),
        const SizedBox(height: AppSpacing.sm + 4),
        ...completedTasks.asMap().entries.map((entry) {
          final index = entry.key;
          final task = entry.value;
          return TaskCardWidget(
            key: ValueKey(task.id),
            task: task,
            index: index,
            onToggle: () => onToggle(task.id),
            onDelete: () => onDelete(task.id),
          );
        }),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/tasks_provider.dart';
import '../widgets/header_widget.dart';
import '../widgets/suggestion_card_widget.dart';
import '../widgets/task_list_widget.dart';
import '../widgets/empty_state_widget.dart';
import '../widgets/chat_input_widget.dart';

/// Home Screen - Main task list view
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  void _showToast(
    BuildContext context,
    String message, {
    bool isSuccess = true,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isSuccess ? AppColors.success : AppColors.error,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _handleTaskComplete(BuildContext context, WidgetRef ref, String id) {
    ref.read(tasksProvider.notifier).toggleTask(id);
    _showToast(context, 'Nice! ✨');

    // Check if all tasks are completed
    final activeTasks = ref.read(activeTasksProvider);
    if (activeTasks.isEmpty) {
      Future.delayed(const Duration(milliseconds: 300), () {
        _showToast(context, "All done! You're amazing! 🎉");
      });
    }
  }

  void _handleTaskDelete(BuildContext context, WidgetRef ref, String id) {
    ref.read(tasksProvider.notifier).deleteTask(id);
    _showToast(context, 'Task deleted', isSuccess: false);
  }

  void _handleSendMessage(BuildContext context, WidgetRef ref, String message) {
    // TODO: Process message with AI backend
    // For now, just add it as a task
    ref.read(tasksProvider.notifier).addTask(message);
    _showToast(context, 'Processing: "$message" 🤖');
  }

  void _handleVoiceStart(BuildContext context) {
    _showToast(context, 'Listening... 🎤');
  }

  void _handleAcceptSuggestion(BuildContext context) {
    _showToast(context, 'Added to your list! 🚀');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeTasks = ref.watch(activeTasksProvider);
    final completedTasks = ref.watch(completedTasksProvider);
    final suggestedTask = ref.watch(suggestedTaskProvider);
    final streakDays = ref.watch(streakDaysProvider);
    final greeting = HeaderWidget.getGreeting();

    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      body: Stack(
        children: [
          // Decorative gradient mesh background
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: AppColors.backgroundMesh,
              ),
            ),
          ),

          // Main Content
          Column(
            children: [
              // Header
              HeaderWidget(streakDays: streakDays, greeting: greeting),

              // Scrollable Content
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      const SizedBox(height: 16),

                      // Suggestion Card (only if there are active tasks)
                      if (suggestedTask != null) ...[
                        SuggestionCardWidget(
                          suggestedTask: suggestedTask,
                          onAccept: () => _handleAcceptSuggestion(context),
                        ),
                        const SizedBox(height: 24),
                      ],

                      // Task List or Empty State
                      if (activeTasks.isEmpty && completedTasks.isEmpty)
                        const EmptyStateWidget()
                      else
                        TaskListWidget(
                          activeTasks: activeTasks,
                          completedTasks: completedTasks,
                          onToggle: (id) =>
                              _handleTaskComplete(context, ref, id),
                          onDelete: (id) => _handleTaskDelete(context, ref, id),
                        ),

                      // Bottom padding for chat input
                      const SizedBox(height: 140),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Chat Input (Fixed at bottom)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: ChatInputWidget(
              onSend: (message) => _handleSendMessage(context, ref, message),
              onVoiceStart: () => _handleVoiceStart(context),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/task.dart';
import '../../domain/task_priority.dart';

/// Tasks State Provider (Riverpod)
/// Manages the list of tasks with immutable state updates
class TasksNotifier extends StateNotifier<List<Task>> {
  TasksNotifier() : super(_initialTasks);

  // Initial sample tasks (matching React design)
  static final List<Task> _initialTasks = [
    Task.create(text: 'Review project proposal', priority: TaskPriority.high),
    Task.create(
      text: 'Buy groceries for the week',
      priority: TaskPriority.medium,
    ),
    Task.create(text: 'Call mom to catch up', priority: TaskPriority.medium),
    Task.create(text: 'Water the plants', priority: TaskPriority.low),
  ];

  /// Add a new task
  void addTask(String text, {TaskPriority priority = TaskPriority.medium}) {
    final newTask = Task.create(text: text, priority: priority);
    state = [...state, newTask];
  }

  /// Toggle task completion
  void toggleTask(String id) {
    state = [
      for (final task in state)
        if (task.id == id) task.toggleCompleted() else task,
    ];
  }

  /// Delete task
  void deleteTask(String id) {
    state = state.where((task) => task.id != id).toList();
  }

  /// Update task text
  void updateTaskText(String id, String newText) {
    state = [
      for (final task in state)
        if (task.id == id) task.copyWith(text: newText) else task,
    ];
  }

  /// Update task priority
  void updateTaskPriority(String id, TaskPriority newPriority) {
    state = [
      for (final task in state)
        if (task.id == id) task.copyWith(priority: newPriority) else task,
    ];
  }

  /// Clear all completed tasks
  void clearCompleted() {
    state = state.where((task) => !task.completed).toList();
  }

  /// Get active tasks count
  int get activeTasksCount => state.where((task) => !task.completed).length;

  /// Get completed tasks count
  int get completedTasksCount => state.where((task) => task.completed).length;
}

/// Provider for tasks state
final tasksProvider = StateNotifierProvider<TasksNotifier, List<Task>>((ref) {
  return TasksNotifier();
});

/// Derived provider: Active tasks only
final activeTasksProvider = Provider<List<Task>>((ref) {
  final tasks = ref.watch(tasksProvider);
  return tasks.where((task) => !task.completed).toList();
});

/// Derived provider: Completed tasks only
final completedTasksProvider = Provider<List<Task>>((ref) {
  final tasks = ref.watch(tasksProvider);
  return tasks.where((task) => task.completed).toList();
});

/// Derived provider: Suggested task (highest priority + oldest)
final suggestedTaskProvider = Provider<Task?>((ref) {
  final activeTasks = ref.watch(activeTasksProvider);
  if (activeTasks.isEmpty) return null;

  // Sort by priority first, then by age
  final sorted = [...activeTasks]
    ..sort((a, b) {
      // Compare priority (high -> medium -> low)
      final priorityCompare = a.priority.index.compareTo(b.priority.index);
      if (priorityCompare != 0) return priorityCompare;

      // If same priority, older tasks first
      return a.createdAt.compareTo(b.createdAt);
    });

  return sorted.first;
});

/// Derived provider: Active tasks count
final activeTasksCountProvider = Provider<int>((ref) {
  final activeTasks = ref.watch(activeTasksProvider);
  return activeTasks.length;
});

/// Derived provider: Streak days (placeholder for now)
final streakDaysProvider = Provider<int>((ref) {
  // TODO: Implement actual streak calculation
  // For now, return a mock value
  return 7;
});

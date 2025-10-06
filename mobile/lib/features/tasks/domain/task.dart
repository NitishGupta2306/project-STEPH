import 'package:uuid/uuid.dart';
import 'task_priority.dart';

/// Task Model
class Task {
  final String id;
  final String text;
  final TaskPriority priority;
  final bool completed;
  final DateTime createdAt;

  const Task({
    required this.id,
    required this.text,
    required this.priority,
    required this.completed,
    required this.createdAt,
  });

  /// Create a new task with generated ID
  factory Task.create({
    required String text,
    TaskPriority priority = TaskPriority.medium,
  }) {
    return Task(
      id: const Uuid().v4(),
      text: text,
      priority: priority,
      completed: false,
      createdAt: DateTime.now(),
    );
  }

  /// Copy with (immutable updates)
  Task copyWith({
    String? id,
    String? text,
    TaskPriority? priority,
    bool? completed,
    DateTime? createdAt,
  }) {
    return Task(
      id: id ?? this.id,
      text: text ?? this.text,
      priority: priority ?? this.priority,
      completed: completed ?? this.completed,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  /// Toggle completion status
  Task toggleCompleted() => copyWith(completed: !completed);

  /// Get days since creation
  int get daysSinceCreated {
    final now = DateTime.now();
    final difference = now.difference(createdAt);
    return difference.inDays;
  }

  /// JSON serialization (for future API integration)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'priority': priority.name,
      'completed': completed,
      'created_at': createdAt.toIso8601String(),
    };
  }

  /// JSON deserialization
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] as String,
      text: json['text'] as String,
      priority: TaskPriority.values.firstWhere(
        (p) => p.name == json['priority'],
        orElse: () => TaskPriority.medium,
      ),
      completed: json['completed'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Task && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'Task(id: $id, text: $text, priority: ${priority.name}, completed: $completed)';
  }
}

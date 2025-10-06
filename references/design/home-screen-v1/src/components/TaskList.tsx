import { TaskCard } from "./TaskCard";
import { motion } from "motion/react";

interface Task {
  id: string;
  text: string;
  priority: 'high' | 'medium' | 'low';
  completed: boolean;
}

interface TaskListProps {
  tasks: Task[];
  onToggle: (id: string) => void;
  onDelete: (id: string) => void;
}

export function TaskList({ tasks, onToggle, onDelete }: TaskListProps) {
  const activeTasks = tasks.filter(t => !t.completed);
  const completedTasks = tasks.filter(t => t.completed);

  return (
    <div className="px-6 py-6">
      {/* Header */}
      <div className="flex items-center gap-2 mb-4">
        <h2 style={{ fontSize: '24px', fontWeight: '600', color: '#111827' }}>
          Your Tasks
        </h2>
        {activeTasks.length > 0 && (
          <motion.div
            initial={{ scale: 0 }}
            animate={{ scale: 1 }}
            className="bg-gradient-to-br from-[#8B5CF6] to-[#EC4899] text-white px-2.5 py-0.5 rounded-full"
            style={{ fontSize: '13px', fontWeight: '600' }}
          >
            {activeTasks.length}
          </motion.div>
        )}
      </div>

      {/* Active Tasks */}
      <div className="space-y-3">
        {activeTasks.map((task, index) => (
          <TaskCard
            key={task.id}
            id={task.id}
            text={task.text}
            priority={task.priority}
            completed={task.completed}
            onToggle={onToggle}
            onDelete={onDelete}
            index={index}
          />
        ))}
      </div>

      {/* Completed Tasks */}
      {completedTasks.length > 0 && (
        <motion.div
          initial={{ opacity: 0, height: 0 }}
          animate={{ opacity: 1, height: 'auto' }}
          transition={{ delay: 0.5 }}
          className="mt-6"
        >
          <div style={{ fontSize: '14px', color: '#9CA3AF', fontWeight: '500' }} className="mb-3">
            Completed ✨
          </div>
          <div className="space-y-3">
            {completedTasks.map((task, index) => (
              <TaskCard
                key={task.id}
                id={task.id}
                text={task.text}
                priority={task.priority}
                completed={task.completed}
                onToggle={onToggle}
                onDelete={onDelete}
                index={index}
              />
            ))}
          </div>
        </motion.div>
      )}
    </div>
  );
}

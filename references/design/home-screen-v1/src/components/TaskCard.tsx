import { motion, AnimatePresence } from "motion/react";
import { useState } from "react";
import { Check } from "lucide-react";

interface TaskCardProps {
  id: string;
  text: string;
  priority: 'high' | 'medium' | 'low';
  completed: boolean;
  onToggle: (id: string) => void;
  onDelete: (id: string) => void;
  index: number;
}

const priorityConfig = {
  high: { opacity: 1, size: 16, glow: 'rgba(139, 92, 246, 0.4)' },
  medium: { opacity: 0.6, size: 14, glow: 'rgba(139, 92, 246, 0.3)' },
  low: { opacity: 0.3, size: 12, glow: 'rgba(139, 92, 246, 0.2)' }
};

export function TaskCard({ id, text, priority, completed, onToggle, onDelete, index }: TaskCardProps) {
  const [dragX, setDragX] = useState(0);
  const priorityStyle = priorityConfig[priority];

  return (
    <AnimatePresence mode="wait">
      <motion.div
        initial={{ opacity: 0, y: 20 }}
        animate={{ opacity: 1, y: 0 }}
        exit={{ opacity: 0, x: dragX > 0 ? 300 : -300, transition: { duration: 0.3 } }}
        transition={{ delay: index * 0.05 }}
        drag="x"
        dragConstraints={{ left: 0, right: 0 }}
        dragElastic={0.2}
        onDragEnd={(e, info) => {
          if (info.offset.x > 100) {
            onToggle(id);
          } else if (info.offset.x < -100) {
            onDelete(id);
          }
          setDragX(info.offset.x);
        }}
        whileTap={{ scale: 0.98 }}
        className={`bg-white rounded-2xl p-4 cursor-pointer transition-all duration-300 ${
          completed ? 'opacity-60' : ''
        }`}
        style={{
          boxShadow: completed 
            ? `0 2px 8px rgba(139, 92, 246, 0.08), 0 1px 3px rgba(139, 92, 246, 0.12)`
            : `0 2px 8px rgba(0, 0, 0, 0.04), 0 1px 3px rgba(0, 0, 0, 0.06)`,
          borderLeft: `4px solid rgba(139, 92, 246, ${priorityStyle.opacity})`,
          backgroundColor: 'white'
        }}
      >
        <div className="flex items-center gap-3">
          {/* Custom Checkbox */}
          <motion.button
            whileHover={{ scale: 1.1 }}
            whileTap={{ scale: 0.9 }}
            onClick={() => onToggle(id)}
            className="relative flex-shrink-0"
            style={{ width: '28px', height: '28px' }}
          >
            <div 
              className={`w-full h-full rounded-lg border-2 transition-all duration-300 flex items-center justify-center ${
                completed ? 'bg-gradient-to-br from-[#8B5CF6] to-[#6366F1] border-[#8B5CF6]' : 'border-gray-300'
              }`}
            >
              <AnimatePresence>
                {completed && (
                  <motion.div
                    initial={{ scale: 0, rotate: -180 }}
                    animate={{ scale: 1, rotate: 0 }}
                    exit={{ scale: 0, rotate: 180 }}
                    transition={{ type: "spring", stiffness: 300, damping: 20 }}
                  >
                    <Check className="w-4 h-4 text-white" strokeWidth={3} />
                  </motion.div>
                )}
              </AnimatePresence>
            </div>
          </motion.button>

          {/* Priority Dot */}
          <motion.div
            animate={{
              boxShadow: priority === 'high' 
                ? [`0 0 8px ${priorityStyle.glow}`, `0 0 16px ${priorityStyle.glow}`, `0 0 8px ${priorityStyle.glow}`]
                : `0 0 8px ${priorityStyle.glow}`,
              scale: priority === 'high' ? [1, 1.1, 1] : 1
            }}
            transition={{
              duration: priority === 'high' ? 1.5 : 3,
              repeat: Infinity,
              repeatType: "reverse"
            }}
            className="rounded-full flex-shrink-0"
            style={{
              width: `${priorityStyle.size}px`,
              height: `${priorityStyle.size}px`,
              backgroundColor: '#8B5CF6',
              opacity: priorityStyle.opacity
            }}
          />

          {/* Task Text */}
          <div className="flex-1 relative">
            <motion.span
              style={{
                fontSize: '17px',
                fontWeight: '500',
                color: '#111827',
                position: 'relative'
              }}
            >
              {text}
              {completed && (
                <motion.div
                  initial={{ width: 0 }}
                  animate={{ width: '100%' }}
                  transition={{ duration: 0.3 }}
                  style={{
                    position: 'absolute',
                    top: '50%',
                    left: 0,
                    height: '2px',
                    backgroundColor: '#9CA3AF',
                    transformOrigin: 'left'
                  }}
                />
              )}
            </motion.span>
          </div>
        </div>
      </motion.div>
    </AnimatePresence>
  );
}

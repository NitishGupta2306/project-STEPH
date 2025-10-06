import { motion } from "motion/react";
import { Sparkles } from "lucide-react";

interface SuggestionCardProps {
  suggestedTask: string;
  priority: string;
  addedDaysAgo: number;
  onAccept: () => void;
}

export function SuggestionCard({ suggestedTask, priority, addedDaysAgo, onAccept }: SuggestionCardProps) {
  return (
    <motion.div
      initial={{ opacity: 0, y: 20, rotate: 0 }}
      animate={{ 
        opacity: 1, 
        y: 0,
        rotate: -1,
        scale: [1, 1.02, 1]
      }}
      transition={{ 
        delay: 0.5,
        scale: {
          duration: 3,
          repeat: Infinity,
          repeatType: "reverse"
        }
      }}
      className="mx-6 -mt-6 relative z-10"
    >
      <div 
        className="bg-white rounded-[20px] p-5 relative overflow-hidden"
        style={{
          boxShadow: '0 10px 30px rgba(139, 92, 246, 0.15), 0 4px 12px rgba(236, 72, 153, 0.1)',
          border: '2px solid transparent',
          backgroundImage: 'linear-gradient(white, white), linear-gradient(135deg, #EC4899, #8B5CF6)',
          backgroundOrigin: 'border-box',
          backgroundClip: 'padding-box, border-box'
        }}
      >
        {/* Gradient text header */}
        <div className="flex items-center gap-2 mb-3">
          <span 
            style={{ 
              fontSize: '16px',
              fontWeight: '600',
              background: 'linear-gradient(135deg, #8B5CF6, #EC4899)',
              WebkitBackgroundClip: 'text',
              WebkitTextFillColor: 'transparent',
              backgroundClip: 'text'
            }}
          >
            Ready to crush it? 💪
          </span>
        </div>

        {/* Suggested task */}
        <div style={{ fontSize: '20px', fontWeight: '700', color: '#111827' }} className="mb-2">
          {suggestedTask}
        </div>

        {/* Meta info */}
        <div style={{ fontSize: '12px', color: '#9CA3AF' }} className="mb-4">
          {priority} priority • Added {addedDaysAgo} days ago
        </div>

        {/* CTA Button */}
        <motion.button
          whileHover={{ scale: 1.02 }}
          whileTap={{ scale: 0.98 }}
          onClick={onAccept}
          className="w-full py-3 rounded-full text-white relative overflow-hidden"
          style={{
            background: 'linear-gradient(135deg, #8B5CF6, #EC4899)',
            fontSize: '16px',
            fontWeight: '600',
            boxShadow: '0 4px 12px rgba(139, 92, 246, 0.3)'
          }}
        >
          <motion.div
            initial={{ x: 0 }}
            animate={{ x: [0, 5, 0] }}
            transition={{ duration: 2, repeat: Infinity }}
            className="flex items-center justify-center gap-2"
          >
            Let's do this!
            <Sparkles className="w-4 h-4" />
          </motion.div>
        </motion.button>
      </div>
    </motion.div>
  );
}

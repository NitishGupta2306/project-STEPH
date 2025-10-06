import { motion } from "motion/react";
import { Flame } from "lucide-react";

interface HeaderProps {
  streakDays: number;
  greeting: string;
}

export function Header({ streakDays, greeting }: HeaderProps) {
  const motivationalMessages = [
    "You got this! 💪",
    "One step at a time! 🚀",
    "Focus mode: ON 🎯",
    "Making progress! ⭐"
  ];

  const randomMessage = motivationalMessages[Math.floor(Math.random() * motivationalMessages.length)];

  return (
    <div className="relative bg-gradient-to-br from-[#8B5CF6] to-[#EC4899] pt-12 pb-8 px-6 rounded-b-[32px]">
      {/* Greeting and Logo */}
      <div className="flex items-start justify-between mb-2">
        <div>
          <motion.div 
            initial={{ opacity: 0, y: -10 }}
            animate={{ opacity: 0.8, y: 0 }}
            className="text-white/80 mb-1"
            style={{ fontSize: '14px' }}
          >
            {greeting} 👋
          </motion.div>
          <motion.h1 
            initial={{ opacity: 0, y: -10 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ delay: 0.1 }}
            className="text-white"
            style={{ 
              fontSize: '32px',
              fontWeight: '700',
              textShadow: '0 0 20px rgba(255, 255, 255, 0.3)'
            }}
          >
            STEPH
          </motion.h1>
        </div>
        
        {/* Profile Avatar */}
        <motion.div
          initial={{ scale: 0 }}
          animate={{ scale: 1 }}
          transition={{ delay: 0.2, type: "spring", stiffness: 200 }}
          className="w-12 h-12 rounded-full bg-gradient-to-br from-[#EC4899] to-[#8B5CF6] p-0.5"
        >
          <div className="w-full h-full rounded-full bg-white flex items-center justify-center">
            <span style={{ fontSize: '20px' }}>👤</span>
          </div>
        </motion.div>
      </div>

      {/* Motivational message and Streak */}
      <div className="flex items-center justify-between mt-4">
        <motion.div
          initial={{ opacity: 0, x: -10 }}
          animate={{ opacity: 1, x: 0 }}
          transition={{ delay: 0.3 }}
          className="text-white/90"
          style={{ fontSize: '14px' }}
        >
          {randomMessage}
        </motion.div>
        
        <motion.div
          initial={{ opacity: 0, scale: 0.8 }}
          animate={{ opacity: 1, scale: 1 }}
          transition={{ delay: 0.4, type: "spring" }}
          className="flex items-center gap-1.5 bg-white/20 backdrop-blur-sm px-3 py-1.5 rounded-full"
        >
          <motion.div
            animate={{ 
              scale: [1, 1.2, 1],
            }}
            transition={{ 
              duration: 2,
              repeat: Infinity,
              repeatType: "reverse"
            }}
          >
            <Flame className="w-4 h-4 text-white" fill="currentColor" />
          </motion.div>
          <span className="text-white" style={{ fontSize: '14px', fontWeight: '600' }}>
            {streakDays} days
          </span>
        </motion.div>
      </div>
    </div>
  );
}

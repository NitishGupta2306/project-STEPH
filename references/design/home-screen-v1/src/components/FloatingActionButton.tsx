import { motion } from "motion/react";
import { Mic } from "lucide-react";
import { useState } from "react";

interface FloatingActionButtonProps {
  onClick: () => void;
  showBadge?: boolean;
}

export function FloatingActionButton({ onClick, showBadge = false }: FloatingActionButtonProps) {
  const [isPressed, setIsPressed] = useState(false);

  return (
    <motion.button
      initial={{ scale: 0 }}
      animate={{ 
        scale: 1,
        y: [0, -5, 0]
      }}
      transition={{
        scale: { delay: 0.8, type: "spring", stiffness: 200 },
        y: {
          duration: 5,
          repeat: Infinity,
          repeatType: "reverse",
          ease: "easeInOut"
        }
      }}
      whileHover={{ scale: 1.05 }}
      whileTap={{ scale: 0.95, rotate: 5 }}
      onTapStart={() => setIsPressed(true)}
      onTap={() => {
        setIsPressed(false);
        onClick();
      }}
      onTapCancel={() => setIsPressed(false)}
      className="fixed bottom-6 right-6 w-[72px] h-[72px] rounded-full flex items-center justify-center cursor-pointer relative z-50"
      style={{
        background: 'linear-gradient(135deg, #8B5CF6, #EC4899)',
        boxShadow: '0 8px 24px rgba(139, 92, 246, 0.4), 0 4px 12px rgba(236, 72, 153, 0.3)',
      }}
    >
      {/* Pulsing glow effect */}
      <motion.div
        animate={{
          scale: [1, 1.3, 1],
          opacity: [0.5, 0, 0.5]
        }}
        transition={{
          duration: 2,
          repeat: Infinity,
          repeatType: "reverse"
        }}
        className="absolute inset-0 rounded-full"
        style={{
          background: 'linear-gradient(135deg, #8B5CF6, #EC4899)',
        }}
      />

      {/* Mic Icon */}
      <motion.div
        animate={{
          rotate: isPressed ? 5 : 0
        }}
        className="relative z-10"
      >
        <Mic className="w-8 h-8 text-white" strokeWidth={2.5} />
      </motion.div>

      {/* First-time badge */}
      {showBadge && (
        <motion.div
          initial={{ scale: 0 }}
          animate={{ 
            scale: [1, 1.2, 1],
          }}
          transition={{
            duration: 1,
            repeat: Infinity,
            repeatType: "reverse"
          }}
          className="absolute -top-1 -right-1 text-2xl"
          style={{
            filter: 'drop-shadow(0 2px 4px rgba(0, 0, 0, 0.2))'
          }}
        >
          👋
        </motion.div>
      )}

      {/* Animated gradient background */}
      <motion.div
        animate={{
          background: [
            'linear-gradient(135deg, #8B5CF6, #EC4899)',
            'linear-gradient(135deg, #EC4899, #8B5CF6)',
            'linear-gradient(135deg, #8B5CF6, #EC4899)'
          ]
        }}
        transition={{
          duration: 3,
          repeat: Infinity,
          repeatType: "reverse"
        }}
        className="absolute inset-0 rounded-full -z-10"
      />
    </motion.button>
  );
}

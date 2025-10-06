import { motion } from "motion/react";

export function EmptyState() {
  return (
    <motion.div
      initial={{ opacity: 0, y: 20 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ delay: 0.3 }}
      className="flex flex-col items-center justify-center py-16 px-6"
    >
      {/* Decorative sparkles */}
      <div className="relative mb-8">
        <motion.div
          animate={{
            rotate: [0, 10, -10, 0],
            y: [0, -10, 0]
          }}
          transition={{
            duration: 3,
            repeat: Infinity,
            repeatType: "reverse"
          }}
          style={{ fontSize: '80px' }}
        >
          🎤
        </motion.div>
        
        {/* Floating sparkles */}
        {[...Array(3)].map((_, i) => (
          <motion.div
            key={i}
            initial={{ opacity: 0, scale: 0 }}
            animate={{
              opacity: [0, 1, 0],
              scale: [0, 1, 0],
              x: [0, (i - 1) * 30, (i - 1) * 40],
              y: [0, -20 - i * 10, -30 - i * 15]
            }}
            transition={{
              duration: 2,
              delay: i * 0.3,
              repeat: Infinity,
              repeatDelay: 1
            }}
            className="absolute top-0 left-1/2"
            style={{ fontSize: '20px' }}
          >
            ✨
          </motion.div>
        ))}
      </div>

      {/* Main message */}
      <h3
        style={{
          fontSize: '28px',
          fontWeight: '700',
          background: 'linear-gradient(135deg, #8B5CF6, #EC4899)',
          WebkitBackgroundClip: 'text',
          WebkitTextFillColor: 'transparent',
          backgroundClip: 'text',
          textAlign: 'center',
          marginBottom: '12px'
        }}
      >
        You're all caught up! 🎉
      </h3>

      {/* Subtext */}
      <p
        style={{
          fontSize: '16px',
          color: '#9CA3AF',
          textAlign: 'center',
          maxWidth: '280px',
          lineHeight: '1.6'
        }}
      >
        Tap the{' '}
        <span
          style={{
            background: 'linear-gradient(135deg, #8B5CF6, #EC4899)',
            WebkitBackgroundClip: 'text',
            WebkitTextFillColor: 'transparent',
            backgroundClip: 'text',
            fontWeight: '600'
          }}
        >
          ✨ magic button ✨
        </span>
        {' '}below to add a task
      </p>
    </motion.div>
  );
}

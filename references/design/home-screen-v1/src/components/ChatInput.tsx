import { motion, AnimatePresence } from "motion/react";
import { Mic, Send } from "lucide-react";
import { useState } from "react";

interface ChatInputProps {
  onSend: (message: string) => void;
  onVoiceStart: () => void;
}

export function ChatInput({ onSend, onVoiceStart }: ChatInputProps) {
  const [message, setMessage] = useState("");
  const [isRecording, setIsRecording] = useState(false);

  const handleSend = () => {
    if (message.trim()) {
      onSend(message);
      setMessage("");
    }
  };

  const handleKeyPress = (e: React.KeyboardEvent) => {
    if (e.key === 'Enter' && !e.shiftKey) {
      e.preventDefault();
      handleSend();
    }
  };

  const handleVoiceClick = () => {
    setIsRecording(!isRecording);
    onVoiceStart();
  };

  return (
    <div 
      className="absolute bottom-0 left-0 right-0 px-6 pb-6 pt-4"
      style={{
        background: 'linear-gradient(to top, rgba(255, 255, 255, 0.98) 70%, transparent)',
        backdropFilter: 'blur(8px)'
      }}
    >
      <motion.div
        initial={{ y: 100, opacity: 0 }}
        animate={{ y: 0, opacity: 1 }}
        transition={{ delay: 0.6, type: "spring", stiffness: 200 }}
        className="relative flex items-end gap-3"
      >
        {/* Input Field */}
        <div className="flex-1 relative">
          <motion.div
            animate={{
              boxShadow: message.length > 0 
                ? '0 8px 24px rgba(139, 92, 246, 0.2), 0 4px 12px rgba(236, 72, 153, 0.15)'
                : '0 4px 12px rgba(0, 0, 0, 0.08)'
            }}
            className="relative rounded-[24px] bg-white overflow-hidden"
            style={{
              border: '2px solid',
              borderColor: message.length > 0 ? 'rgba(139, 92, 246, 0.3)' : 'rgba(0, 0, 0, 0.08)'
            }}
          >
            <input
              type="text"
              value={message}
              onChange={(e) => setMessage(e.target.value)}
              onKeyPress={handleKeyPress}
              placeholder="Tell STEPH what to do..."
              className="w-full px-5 py-4 bg-transparent outline-none"
              style={{
                fontSize: '16px',
                color: '#111827'
              }}
            />
            
            {/* Gradient underline animation */}
            <motion.div
              initial={{ scaleX: 0 }}
              animate={{ scaleX: message.length > 0 ? 1 : 0 }}
              className="absolute bottom-0 left-0 right-0 h-[2px]"
              style={{
                background: 'linear-gradient(90deg, #8B5CF6, #EC4899)',
                transformOrigin: 'left'
              }}
            />
          </motion.div>
        </div>

        {/* Send/Voice Button */}
        <AnimatePresence mode="wait">
          {message.trim().length > 0 ? (
            <motion.button
              key="send"
              initial={{ scale: 0, rotate: -180 }}
              animate={{ scale: 1, rotate: 0 }}
              exit={{ scale: 0, rotate: 180 }}
              whileHover={{ scale: 1.05 }}
              whileTap={{ scale: 0.95 }}
              onClick={handleSend}
              className="w-14 h-14 rounded-full flex items-center justify-center flex-shrink-0"
              style={{
                background: 'linear-gradient(135deg, #8B5CF6, #EC4899)',
                boxShadow: '0 4px 16px rgba(139, 92, 246, 0.4)'
              }}
            >
              <Send className="w-5 h-5 text-white" fill="white" />
            </motion.button>
          ) : (
            <motion.button
              key="voice"
              initial={{ scale: 0, rotate: 180 }}
              animate={{ 
                scale: 1, 
                rotate: 0,
                y: [0, -3, 0]
              }}
              exit={{ scale: 0, rotate: -180 }}
              transition={{
                y: {
                  duration: 2,
                  repeat: Infinity,
                  repeatType: "reverse",
                  ease: "easeInOut"
                }
              }}
              whileHover={{ scale: 1.05 }}
              whileTap={{ scale: 0.95 }}
              onClick={handleVoiceClick}
              className="w-14 h-14 rounded-full flex items-center justify-center relative flex-shrink-0"
              style={{
                background: 'linear-gradient(135deg, #8B5CF6, #EC4899)',
                boxShadow: '0 4px 16px rgba(139, 92, 246, 0.4)'
              }}
            >
              {/* Pulsing glow for recording */}
              <AnimatePresence>
                {isRecording && (
                  <motion.div
                    initial={{ scale: 1, opacity: 0.5 }}
                    animate={{
                      scale: [1, 1.5, 1],
                      opacity: [0.5, 0, 0.5]
                    }}
                    exit={{ opacity: 0 }}
                    transition={{
                      duration: 1.5,
                      repeat: Infinity,
                      repeatType: "reverse"
                    }}
                    className="absolute inset-0 rounded-full"
                    style={{
                      background: 'linear-gradient(135deg, #8B5CF6, #EC4899)',
                    }}
                  />
                )}
              </AnimatePresence>

              <motion.div
                animate={{
                  scale: isRecording ? [1, 1.2, 1] : 1
                }}
                transition={{
                  duration: 0.8,
                  repeat: isRecording ? Infinity : 0
                }}
                className="relative z-10"
              >
                <Mic className="w-6 h-6 text-white" strokeWidth={2.5} />
              </motion.div>

              {/* Subtle glow animation */}
              <motion.div
                animate={{
                  scale: [1, 1.2, 1],
                  opacity: [0.3, 0, 0.3]
                }}
                transition={{
                  duration: 2.5,
                  repeat: Infinity,
                  repeatType: "reverse"
                }}
                className="absolute inset-0 rounded-full -z-10"
                style={{
                  background: 'linear-gradient(135deg, #8B5CF6, #EC4899)',
                }}
              />
            </motion.button>
          )}
        </AnimatePresence>
      </motion.div>

      {/* Helper Text */}
      <motion.p
        initial={{ opacity: 0 }}
        animate={{ opacity: message.length > 0 ? 0 : 0.5 }}
        className="text-center mt-2 text-xs"
        style={{ color: '#9CA3AF' }}
      >
        Type or tap the mic to chat with STEPH
      </motion.p>
    </div>
  );
}

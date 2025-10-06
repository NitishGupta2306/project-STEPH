import { useState, useEffect } from "react";
import { motion, AnimatePresence } from "motion/react";
import { Header } from "./components/Header";
import { SuggestionCard } from "./components/SuggestionCard";
import { TaskList } from "./components/TaskList";
import { ChatInput } from "./components/ChatInput";
import { EmptyState } from "./components/EmptyState";
import { ConfettiEffect } from "./components/ConfettiEffect";
import { toast, Toaster } from "sonner@2.0.3";

interface Task {
  id: string;
  text: string;
  priority: 'high' | 'medium' | 'low';
  completed: boolean;
}

export default function App() {
  const [tasks, setTasks] = useState<Task[]>([
    { id: '1', text: 'Review project proposal', priority: 'high', completed: false },
    { id: '2', text: 'Buy groceries for the week', priority: 'medium', completed: false },
    { id: '3', text: 'Call mom to catch up', priority: 'medium', completed: false },
    { id: '4', text: 'Water the plants', priority: 'low', completed: false }
  ]);

  const [confettiTrigger, setConfettiTrigger] = useState(false);
  const [showAllDoneConfetti, setShowAllDoneConfetti] = useState(false);
  const [consecutiveCompletes, setConsecutiveCompletes] = useState(0);

  // Get time-based greeting
  const getGreeting = () => {
    const hour = new Date().getHours();
    if (hour < 12) return "Good morning! ☀️";
    if (hour < 18) return "Good afternoon! 🌤️";
    return "Good evening! 🌙";
  };

  const handleToggleTask = (id: string) => {
    setTasks(prevTasks => {
      const task = prevTasks.find(t => t.id === id);
      if (task && !task.completed) {
        // Task is being completed
        setConfettiTrigger(true);
        setTimeout(() => setConfettiTrigger(false), 100);
        toast.success("Nice! ✨", {
          duration: 2000,
          style: {
            background: 'linear-gradient(135deg, #8B5CF6, #EC4899)',
            color: 'white',
            border: 'none'
          }
        });
        
        setConsecutiveCompletes(prev => prev + 1);

        // Check if all tasks will be completed
        const remainingTasks = prevTasks.filter(t => !t.completed && t.id !== id);
        if (remainingTasks.length === 0) {
          setTimeout(() => {
            setShowAllDoneConfetti(true);
            toast.success("All done! You're amazing! 🎉", {
              duration: 3000,
              style: {
                background: 'linear-gradient(135deg, #8B5CF6, #EC4899)',
                color: 'white',
                border: 'none',
                fontSize: '16px',
                fontWeight: '600'
              }
            });
          }, 300);
        }
      }
      
      return prevTasks.map(t =>
        t.id === id ? { ...t, completed: !t.completed } : t
      );
    });
  };

  const handleDeleteTask = (id: string) => {
    setTasks(prevTasks => prevTasks.filter(t => t.id !== id));
    toast.error("Task deleted", {
      duration: 2000
    });
  };

  const handleAcceptSuggestion = () => {
    toast.success("Added to your list! 🚀", {
      duration: 2000,
      style: {
        background: 'linear-gradient(135deg, #8B5CF6, #EC4899)',
        color: 'white',
        border: 'none'
      }
    });
  };

  const handleSendMessage = (message: string) => {
    // Here you would send the message to your AI backend
    toast.success(`Processing: "${message}" 🤖`, {
      duration: 3000,
      style: {
        background: 'linear-gradient(135deg, #8B5CF6, #EC4899)',
        color: 'white',
        border: 'none'
      }
    });
    
    // Example: Add as a task (you would parse this via AI)
    const newTask: Task = {
      id: Date.now().toString(),
      text: message,
      priority: 'medium',
      completed: false
    };
    setTasks(prev => [...prev, newTask]);
  };

  const handleVoiceStart = () => {
    toast.info("Listening... 🎤", {
      duration: 2000,
      style: {
        background: 'linear-gradient(135deg, #8B5CF6, #EC4899)',
        color: 'white',
        border: 'none'
      }
    });
  };

  const activeTasks = tasks.filter(t => !t.completed);

  useEffect(() => {
    if (showAllDoneConfetti) {
      // Full screen confetti for completing all tasks
      const duration = 2000;
      const end = Date.now() + duration;
      const colors = ['#8B5CF6', '#EC4899', '#ffffff'];

      (function frame() {
        confetti({
          particleCount: 5,
          angle: 60,
          spread: 55,
          origin: { x: 0, y: 0.6 },
          colors: colors
        });
        confetti({
          particleCount: 5,
          angle: 120,
          spread: 55,
          origin: { x: 1, y: 0.6 },
          colors: colors
        });

        if (Date.now() < end) {
          requestAnimationFrame(frame);
        }
      }());

      setShowAllDoneConfetti(false);
    }
  }, [showAllDoneConfetti]);

  return (
    <div className="size-full flex items-center justify-center bg-gray-50">
      {/* Mobile Container */}
      <div 
        className="relative bg-white overflow-hidden"
        style={{
          width: '375px',
          height: '812px',
          boxShadow: '0 20px 60px rgba(0, 0, 0, 0.3)',
          borderRadius: '40px'
        }}
      >
        {/* Decorative gradient mesh background */}
        <div 
          className="absolute inset-0 opacity-20 pointer-events-none"
          style={{
            background: 'radial-gradient(circle at 20% 30%, rgba(139, 92, 246, 0.08) 0%, transparent 50%), radial-gradient(circle at 80% 70%, rgba(236, 72, 153, 0.08) 0%, transparent 50%)'
          }}
        />

        {/* Scrollable Content */}
        <div className="relative h-full overflow-y-auto">
          {/* Header */}
          <Header streakDays={7} greeting={getGreeting()} />

          {/* Suggestion Card */}
          {activeTasks.length > 0 && (
            <SuggestionCard
              suggestedTask="Call dentist"
              priority="High"
              addedDaysAgo={2}
              onAccept={handleAcceptSuggestion}
            />
          )}

          {/* Task List or Empty State */}
          <AnimatePresence mode="wait">
            {tasks.length === 0 ? (
              <motion.div
                key="empty"
                initial={{ opacity: 0 }}
                animate={{ opacity: 1 }}
                exit={{ opacity: 0 }}
              >
                <EmptyState />
              </motion.div>
            ) : (
              <motion.div
                key="tasks"
                initial={{ opacity: 0 }}
                animate={{ opacity: 1 }}
                exit={{ opacity: 0 }}
              >
                <TaskList
                  tasks={tasks}
                  onToggle={handleToggleTask}
                  onDelete={handleDeleteTask}
                />
              </motion.div>
            )}
          </AnimatePresence>

          {/* Bottom padding for Chat Input */}
          <div className="h-32" />
        </div>

        {/* Chat Input - Inside phone at bottom */}
        <ChatInput onSend={handleSendMessage} onVoiceStart={handleVoiceStart} />

        {/* Confetti Effect */}
        <ConfettiEffect trigger={confettiTrigger} />

        {/* Toast Notifications */}
        <Toaster 
          position="top-center"
          toastOptions={{
            style: {
              marginTop: '60px'
            }
          }}
        />
      </div>
    </div>
  );
}

# Project S.T.E.P.H - Initial Braindump
**October 4, 2025**

## Vision
**S.T.E.P.H: Simply Tackling Every Problem Had**

A voice-first AI automation platform designed to handle repetitive cognitive tasks that people with ADHD struggle with. Built on N8N, STEPH acts as a central communication layer managing AI bots across various services, allowing users to focus on hyperfocus activities while automating executive function tasks.

---

## Core Philosophy
- **Voice-first interaction** - Minimal typing/manual input required
- **Intelligent task routing** - STEPH determines which automation to use
- **Graceful failures** - "I can't do this because X. Would you like me to add this to your todo list?"
- **Reduce cognitive load** - Handle working memory, object permanence, and task switching issues
- **JARVIS for ADHD** - Automate the things that drain executive function

---

## Core Features

### 1. Intelligent Notification Management
**Problem:** Notification overload causes distraction or complete muting causes missing important things

**Solution:**
- Scan all incoming notifications (messages, calls, emails, apps)
- Filter based on user-defined conditions
- Only notify for truly important items
- Create summarized notification digest for non-urgent items
- Auto-send busy/away messages when in focus mode

**Benefits:** Phone can stay completely muted except for STEPH, reducing anxiety and distraction

---

### 2. Brain Dump Todo System
**Problem:** Random thoughts interrupt focus, forgetting tasks due to working memory issues

**Solution:**
- Quick capture of any random task/thought (voice or text)
- Automatic categorization and sorting
- Intelligent organization of on/off-topic items
- Smart todo list management
- Context tracking (when you thought of it, what you were doing)

**Benefits:** Reduces working memory burden, addresses object permanence issues

---

### 3. Adaptive Reminder System
**Problem:** Forgetting medications, breaks, routine tasks

**Solution:**
- Medication reminders
- Work break prompts
- Daily routine tasks
- Customizable reminder types
- Context-aware timing (don't remind during meetings, etc.)

**Benefits:** Handles time blindness and routine task management

---

### 4. Automated Digital Organization
**Problem:** Desktop clutter, unorganized downloads, browser tab chaos

**Solution:**
- Nightly scheduled cleanup tasks
- Rename and organize downloaded files into structured folders
- Clean up desktop items automatically
- Organize Chrome tabs into groups
- Smart file naming based on content

**Benefits:** Maintains organization without executive function drain

---

### 5. Information Retrieval & Summarization
**Problem:** "Where did I save that?" and information overload

**Solution:**
- Search across Google Docs/Drive: "Find the file about X"
- Email summarization: "Summarize all emails from today"
- Cross-platform search
- Contextual information retrieval
- Meeting notes and action items extraction

**Benefits:** Reduces time spent searching, improves information access

---

### 6. Decision Fatigue Reducer
**Problem:** "What should I work on?" leads to analysis paralysis and decision overwhelm

**Solution:**
- AI-powered task suggestions based on:
  - Priority levels
  - Current energy level
  - Available time
  - Context (location, time of day)
- Surface archived ideas when no active tasks exist
- "What should I do now?" → Immediate actionable suggestion
- Reduce decision points throughout the day

**Benefits:** Eliminates analysis paralysis, maintains momentum, resurfaces forgotten ideas

---

### 7. Context Switching Tracker
**Problem:** Task switching happens invisibly, making it hard to track what you actually accomplished

**Solution:**
- Passive detection of task switches
- End-of-day summary: "You worked on: A, B, C today"
- Frictionless reporting (auto-detected, not manual logging)
- No interruptions during switches - only reports after the fact
- Track patterns to identify productivity blockers

**Benefits:** Validation of work done, pattern recognition, reduces "what did I even do today?" anxiety

---

### 8. Hyperfocus Protection & Break Management
**Problem:** Hyperfocus leads to burnout, missed meals, dehydration; but interruptions break flow

**Solution:**
- Smart break timing based on research (see notes below)
- Gentle, non-disruptive check-ins
- Integration with focus session tracking
- Hydration/movement reminders
- Option for Pomodoro-style or flexible timing
- **Does NOT break hyperfocus** - uses subtle notifications

**Benefits:** Maintains health during deep work, prevents burnout crashes

**Research Notes:**
- Ultradian rhythm: 90-120 min focus cycles
- Pomodoro: 25 min work / 5 min break (may be too frequent for ADHD hyperfocus)
- Suggested: Adaptive timing based on user patterns + gentle suggestions, not forced breaks

---

### 9. Meeting Scheduler & Body Doubling
**Problem:** Need accountability without human scheduling overhead

**Solution:**
- General meeting coordination
- Virtual body doubling sessions
- Periodic check-ins: "Still working on X?"
- Co-working session scheduling
- Accountability without judgment
- Can work async (scheduled check-ins) or sync (live sessions)

**Benefits:** External accountability structure, reduces isolation during tasks

---

## Technical Architecture

### Input Methods
- **Primary:** Voice notes
- **Secondary:** Text messaging
- **Goal:** Zero-friction input

### Automation Layer
- Built on N8N workflows
- STEPH acts as orchestration layer
- Determines task type and routes to appropriate automation
- Handles cross-platform communication

### Intelligence Layer
- Natural language processing for voice commands
- Task classification
- Priority determination
- Context awareness

---

## Future Enhancements

### Gamification System
- Streak tracking for habits
- Rewards for taking breaks
- Task completion achievements
- Break reminder compliance tracking
- Visual progress dashboards

**Note:** Gamification should be implemented after core features are stable

---

## Competitive Landscape

### Direct Competitors (ADHD-focused tools)
**Goblin Tools** (goblinhacks.org)
- ADHD-specific task breakdown and magic todo
- Simple, focused on task decomposition
- No automation, voice, or cross-platform integration
- Free/donation-based

**Brili / Tiimo**
- Visual routine and time management apps
- Good for kids and structured routines
- No AI, limited automation
- Mobile-only, subscription model

**Inflow / Finch**
- ADHD coaching and gamified habit tracking
- Focus on education and CBT strategies
- No automation or task management
- Subscription-based

### Adjacent Competitors (AI productivity)
**Motion / Reclaim.ai**
- AI calendar optimization and task scheduling
- Not ADHD-specific, focuses on calendar tetris
- Premium pricing ($30-40/mo)
- Limited voice, no notification management

**Sunsama / Akiflow**
- Daily planning and task consolidation
- Heavy manual input required (friction)
- No ADHD-specific features
- Expensive ($20-30/mo)

### Automation Platforms
**IFTTT / Zapier / Make**
- General automation, DIY setup
- No ADHD focus, requires technical knowledge
- STEPH uses N8N but adds intelligence layer on top

### Focus/Blocking Tools
**Freedom / Opal / one sec**
- Reactive distraction blocking
- Don't handle tasks, notifications, or organization
- Supplement to STEPH, not competitor

### **STEPH's Unique Position**
**No one is doing:** Voice-first + ADHD-specific + intelligent automation + unified platform
- Closest is Goblin Tools (limited scope) + Motion (not ADHD-focused)
- Market gap: Comprehensive ADHD executive function support system
- Potential to be the "operating system" for ADHD productivity

---

## Questions to Explore
- What platforms/services to integrate first?
- How to handle privacy/security for notification scanning?
- Self-hosted vs cloud for different components?
- Mobile app vs web interface vs both?
- How to make voice input work across different contexts (phone, desktop, etc.)?

---

## Next Steps
1. Define MVP scope
2. Map out N8N workflow architecture
3. Choose initial integrations
4. Design voice input system
5. Create notification scanning prototype

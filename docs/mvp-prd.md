# Product Requirements Document: STEPH MVP
**Version 1.0 - October 4, 2025**

## Executive Summary

**Product:** STEPH (Simply Tackling Every Problem Had)
**Version:** MVP (Minimum Viable Product)
**Target Users:** Individuals with ADHD who struggle with task management and executive function
**Goal:** Prove voice-first todo/reminder system reduces friction and helps users stay organized

---

## Problem Statement

People with ADHD face three core challenges:
1. **Friction kills action** - Typing tasks takes effort, so thoughts get lost
2. **Out of sight, out of mind** - No visual task list means forgetting everything
3. **Decision paralysis** - "What should I work on?" leads to doing nothing

**Current solutions fail because:**
- Todo apps require too much manual input (typing, categorizing, organizing)
- Voice assistants (Siri, Alexa) don't understand context or provide visual lists
- Productivity apps assume neurotypical executive function

---

## MVP Scope

### What We're Building
A **voice-first task management system** that:
- Accepts voice input via Telegram
- Stores tasks in Google Sheets (visual, always accessible)
- Suggests what to work on (reduces decision fatigue)
- Sends reminders

### What We're NOT Building (Yet)
- ❌ Custom mobile app (Phase 3)
- ❌ Advanced AI routing (Phase 2)
- ❌ Notification filtering
- ❌ File organization
- ❌ Email integration
- ❌ Context tracking
- ❌ Gamification

---

## Success Metrics

### Primary Metrics (Must achieve)
1. **Daily Active Usage:** User interacts with STEPH 3+ times/day for 7 consecutive days
2. **Task Completion Rate:** 50%+ of added tasks get checked off within 7 days
3. **Voice Adoption:** 70%+ of task inputs via voice (vs typing)

### Secondary Metrics (Nice to have)
1. User reports reduced anxiety about forgetting tasks
2. User checks Google Sheet 2+ times/day
3. User uses "/suggest" feature daily

### Failure Criteria (Pivot if true)
- User stops using after 3 days
- User prefers existing todo app
- Voice input feels more annoying than helpful

---

## User Stories

### Core User Stories (MVP Must-Haves)

**US-1: Add Task via Voice**
- **As a** busy ADHD user
- **I want to** speak a task and have it saved
- **So that** I don't forget fleeting thoughts

**Acceptance Criteria:**
- [ ] User sends voice message to Telegram bot
- [ ] Telegram auto-transcribes voice to text
- [ ] Task appears in Google Sheet within 5 seconds
- [ ] User receives confirmation message
- [ ] Task is visible in Sheet with default "Medium" priority

---

**US-2: View All Tasks**
- **As a** user
- **I want to** see all my tasks in one place
- **So that** I can plan my day

**Acceptance Criteria:**
- [ ] User sends "/list" command
- [ ] Receives formatted list of incomplete tasks
- [ ] List shows priority indicators (🔴🟡🟢)
- [ ] Completed tasks don't appear in list
- [ ] User can open Google Sheet and see same tasks

---

**US-3: Complete Tasks**
- **As a** user
- **I want to** mark tasks as done
- **So that** I feel accomplished and reduce list clutter

**Acceptance Criteria:**
- [ ] User checks checkbox in Google Sheet
- [ ] Next "/list" command excludes completed tasks
- [ ] Completed tasks remain visible in Sheet (grayed out)

---

**US-4: Get Task Suggestion**
- **As a** user with decision fatigue
- **I want** STEPH to tell me what to work on
- **So that** I can start working without overthinking

**Acceptance Criteria:**
- [ ] User sends "/suggest" command
- [ ] STEPH suggests highest priority incomplete task
- [ ] Message includes task count remaining
- [ ] Ranking: High → Medium → Low → oldest first

---

**US-5: Set Reminder**
- **As a** user
- **I want to** create reminders via voice
- **So that** I remember time-sensitive things

**Acceptance Criteria:**
- [ ] User sends "remind me to X" message
- [ ] Reminder saved to Google Sheet
- [ ] User receives confirmation
- [ ] (MVP: User manually sets time in Sheet)

---

### Secondary User Stories (Nice to Have)

**US-6: Edit Tasks Manually**
- User can edit task text, change priority, add categories in Google Sheet
- Changes persist across all views

**US-7: Add Task via Text**
- User can type "todo X" instead of voice
- Works identically to voice input

---

## Technical Architecture

### System Components

```
┌─────────────────┐
│  Telegram Bot   │ ← User voice/text input
└────────┬────────┘
         ↓
┌─────────────────┐
│   N8N Workflows │ ← Automation logic
└────────┬────────┘
         ↓
┌─────────────────┐
│ Google Sheets   │ ← Data storage & visual UI
└─────────────────┘
```

### Technology Stack
- **Input Layer:** Telegram Bot API
- **Logic Layer:** N8N (self-hosted on Hostinger VPS)
- **Storage Layer:** Google Sheets API
- **Hosting:** Existing Hostinger VPS (8GB RAM, 2 core CPU)

---

## Features Specification

### Feature 1: Voice Task Capture

**Description:** User sends voice message, task is saved to Google Sheet

**Technical Implementation:**
1. Telegram receives voice message
2. Telegram auto-transcribes to text
3. N8N Telegram Trigger receives message
4. N8N Function node extracts task (removes "todo", "task" keywords)
5. N8N Google Sheets node appends row:
   - Column A (Task): Extracted text
   - Column B (Status): FALSE
   - Column C (Priority): "Medium"
   - Column D (Created): Current date
   - Column E (Category): Empty
6. N8N Telegram node sends confirmation: "✅ Added: {task}"

**Edge Cases:**
- Empty message → respond "I didn't catch that, try again"
- No keywords → treat entire message as task
- Very long message (>200 chars) → truncate, warn user

---

### Feature 2: Task List Retrieval

**Description:** User requests list of incomplete tasks

**Technical Implementation:**
1. N8N Telegram Trigger receives "/list" or "show tasks"
2. N8N Google Sheets node reads all rows
3. N8N Function node:
   - Filters Status = FALSE (unchecked)
   - Sorts by Priority (High → Med → Low)
   - Formats with emojis (🔴🟡🟢)
   - Creates numbered list
4. N8N Telegram node sends formatted message

**Edge Cases:**
- No tasks → "You're all caught up! 🎉"
- 20+ tasks → show first 10, add "...and 12 more. Check your Sheet!"

---

### Feature 3: Task Suggestion

**Description:** AI suggests what to work on next

**Technical Implementation:**
1. N8N reads incomplete tasks from Sheet
2. Ranking algorithm:
   - Priority score: High=3, Med=2, Low=1
   - Age score: +0.1 per day old
   - Combined score = priority + age
   - Pick highest score
3. Send suggestion with context: "💡 I suggest: {task}. You have {N} other tasks."

**Edge Cases:**
- No tasks → "No tasks yet! Add one to get started."
- All same priority → pick oldest

---

### Feature 4: Reminder Creation

**Description:** User creates time-based reminder

**MVP Implementation:**
1. Extract reminder text from message
2. Save to "Reminders" tab in Sheet
3. User manually sets time in Sheet
4. (Future: N8N scheduled workflow checks Sheet, sends reminders)

**Phase 2 Enhancement:**
- Parse time from message ("tomorrow 3pm")
- Auto-populate "When" column
- N8N cron job sends Telegram message at specified time

---

## Google Sheets Structure

### Sheet 1: "Todos"

| Column | Name | Type | Default | Notes |
|--------|------|------|---------|-------|
| A | Task | Text | - | Task description |
| B | Status | Checkbox | FALSE | Unchecked = incomplete |
| C | Priority | Dropdown | Medium | High/Medium/Low |
| D | Created | Date | TODAY() | Auto-populated |
| E | Category | Text | - | Optional, user-added |

**Formatting:**
- Header row frozen
- Checkbox validation on column B
- Dropdown validation on column C

---

### Sheet 2: "Reminders"

| Column | Name | Type | Default | Notes |
|--------|------|------|---------|-------|
| A | Reminder | Text | - | What to be reminded about |
| B | When | DateTime | - | User sets manually (MVP) |
| C | Sent | Checkbox | FALSE | Marked TRUE after sending |
| D | Created | Date | TODAY() | Auto-populated |

---

## N8N Workflows

### Workflow 1: "Add Todo"
- **Trigger:** Telegram message (keyword: "todo", "task", "add")
- **Nodes:** Telegram Trigger → Function → Google Sheets → Telegram Response
- **Execution Time:** <3 seconds

### Workflow 2: "List Todos"
- **Trigger:** Telegram message (keyword: "/list", "show tasks")
- **Nodes:** Telegram Trigger → Google Sheets → Function → Telegram Response
- **Execution Time:** <5 seconds

### Workflow 3: "Suggest Task"
- **Trigger:** Telegram message (keyword: "/suggest", "what should i")
- **Nodes:** Telegram Trigger → Google Sheets → Function (ranking) → Telegram Response
- **Execution Time:** <5 seconds

### Workflow 4: "Add Reminder"
- **Trigger:** Telegram message (keyword: "remind")
- **Nodes:** Telegram Trigger → Function → Google Sheets → Telegram Response
- **Execution Time:** <3 seconds

---

## User Experience Flow

### First-Time Setup (5 minutes)
1. User receives link to STEPH Telegram bot
2. User clicks link, starts bot
3. Bot sends welcome: "Hi! I'm STEPH. Try saying: 'todo buy milk'"
4. User tries voice input
5. Bot confirms task added
6. Bot sends Google Sheet link: "View your tasks here: [link]"
7. User opens Sheet, sees task

### Daily Usage
**Morning:**
1. User: "What should I work on?"
2. STEPH: "💡 I suggest: Call dentist. You have 4 other tasks."
3. User works on task
4. Opens Google Sheet, checks box when done

**Throughout Day:**
- Random thought → voice message to STEPH → saved
- Check Sheet periodically to see progress
- Mark tasks complete as finished

**Evening:**
- Review Sheet
- Check off completed tasks
- Plan tomorrow (add high-priority tasks)

---

## User Testing Plan

### Beta Testers: 3-5 ADHD individuals

### Week 1: Onboarding & Initial Usage
- [ ] Send setup instructions
- [ ] Schedule 15-min onboarding call
- [ ] Ask to use daily, track in journal
- [ ] Mid-week check-in (what's working/not?)

### Week 2: Real Usage
- [ ] No prompting, observe natural usage
- [ ] Track metrics (tasks added, completed, /suggest usage)
- [ ] End-of-week survey

### Survey Questions:
1. Did STEPH reduce friction for task capture? (1-10)
2. Did you check Google Sheet daily? Why/why not?
3. Did "/suggest" help with decision fatigue? (1-10)
4. What feature did you use most?
5. What was most frustrating?
6. Would you pay for this? How much?

---

## Release Criteria

### Must Have (Blockers)
- [ ] All 4 N8N workflows functional
- [ ] Voice transcription works 90%+ accuracy
- [ ] Google Sheet updates within 5 seconds
- [ ] No data loss (tasks persist)
- [ ] Works on iOS and Android Telegram

### Should Have (Fix Before Launch)
- [ ] Error handling (empty messages, Sheet API failures)
- [ ] Welcome message on first interaction
- [ ] Help command (/help shows available commands)

### Nice to Have (Post-MVP)
- [ ] End-of-day summary
- [ ] Congrats on task completion
- [ ] Smart priority bumping

---

## Timeline

### Week 1: Setup
- Day 1-2: Google Sheets + Telegram bot setup
- Day 3-4: Build N8N workflows
- Day 5-7: Testing and bug fixes

### Week 2: Beta Testing
- Invite 3-5 testers
- Daily monitoring
- Quick iteration on bugs

### Week 3: Refinement
- Fix critical issues
- Add polish (better messages, error handling)
- Prepare for Phase 2

---

## Post-MVP Roadmap

### Phase 2: Intelligence Layer (2-3 weeks)
- Python FastAPI backend
- LLM-based intent classification
- Automatic time parsing for reminders
- Multi-turn conversations

### Phase 3: Flutter App (4-6 weeks)
- Native iOS app
- Beautiful task list UI (replace Google Sheets as viewer)
- Native voice input
- Offline support
- Widgets, Siri shortcuts

### Phase 4: Advanced Features (Ongoing)
- Notification filtering
- Context tracking
- File organization
- Email summarization
- Gamification

---

## Risks & Mitigations

| Risk | Impact | Probability | Mitigation |
|------|--------|-------------|------------|
| Telegram voice transcription inaccurate | High | Medium | Allow text input fallback, add confirmation step |
| Google Sheets API rate limits | Medium | Low | Cache reads, batch writes, upgrade to paid tier if needed |
| Users forget to check Sheet | High | Medium | Add Telegram "/list" as primary view, Sheet as backup |
| N8N server downtime | High | Low | Monitor uptime, set up alerts, backup workflows |
| User finds voice awkward in public | Medium | Medium | Text input works equally well |

---

## Success Definition

**MVP is successful if:**
1. ✅ 3+ beta testers use it daily for 2 weeks
2. ✅ 60%+ of tasks added get completed
3. ✅ Users report it "helps" (7+/10 rating)
4. ✅ Users would miss it if taken away

**MVP fails if:**
- Users stop after 3 days ("didn't stick")
- Voice feels gimmicky, users only type
- Google Sheets too clunky, users want native app NOW

---

## Open Questions

1. Should we limit number of tasks shown in /list? (avoid overwhelming)
2. How to handle task deletion? (voice command or manual in Sheet?)
3. Should we auto-archive completed tasks after X days?
4. What timezone handling for reminders? (assume user's local time?)

---

## Appendix

### Telegram Bot Commands
```
/start - Welcome message
/help - Show available commands
/list - Show all incomplete tasks
/suggest - Get task suggestion
todo <task> - Add task
remind <text> - Add reminder
```

### Example Messages
**Add Task:**
- Input: "todo buy groceries"
- Output: "✅ Added: buy groceries"

**List Tasks:**
- Input: "/list"
- Output:
  ```
  📋 Your tasks:
  
  1. 🔴 Call dentist
  2. 🟡 Buy groceries
  3. 🟢 Water plants
  ```

**Suggest Task:**
- Input: "/suggest"
- Output: "💡 I suggest: Call dentist. You have 2 other tasks."

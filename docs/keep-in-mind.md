# Keep In Mind - STEPH Development
**Quick reminders for development**

## 🎯 Current Focus

**WE ARE BUILDING MVP ONLY**
- Telegram + N8N + Google Sheets
- 4 workflows: Add todo, List todos, Suggest, Add reminder
- Get it working in one afternoon
- **Don't build Phase 2/3 stuff yet!**

---

## 🔐 Security & API Keys

### NEVER commit these to git:
- [ ] Telegram bot token
- [ ] Google Sheets API credentials
- [ ] N8N credentials/passwords
- [ ] OpenAI API keys (Phase 2)
- [ ] Any user data

### Store secrets in:
- N8N credentials manager (for workflows)
- `.env` file (add to `.gitignore`)
- Environment variables on VPS

### Before any git push:
```bash
# Check for secrets
git diff --staged
# Make sure .env is in .gitignore
cat .gitignore | grep .env
```

---

## 📝 Important Links to Save

### Save these somewhere safe:
- [ ] Telegram bot token (from @BotFather)
- [ ] Telegram bot username
- [ ] Google Sheet ID (from URL)
- [ ] Google service account email (for Sheet sharing)
- [ ] N8N instance URL
- [ ] Hostinger VPS IP/domain
- [ ] VPS SSH credentials

### Document locations:
- MVP PRD: `/project-STEPH/mvp-prd.md`
- Phase 1 Guide: `/project-STEPH/phase-1-telegram-n8n.md`
- Brainstorming: `/project-STEPH/brainstorming-documentation/`

---

## 🚫 What NOT to Build Yet

**Resist the urge!**
- ❌ Custom mobile app (that's Phase 3)
- ❌ Python FastAPI backend (that's Phase 2)
- ❌ Advanced AI routing
- ❌ Automatic time parsing for reminders
- ❌ Notification filtering
- ❌ File organization
- ❌ Email integration
- ❌ Gamification
- ❌ Web dashboard

**If you catch yourself building these, STOP and focus on MVP!**

---

## ✅ MVP Success Criteria

**The ONLY things that matter right now:**
1. Can I speak a task and it appears in my Google Sheet?
2. Can I see my tasks by asking STEPH?
3. Does "/suggest" tell me what to work on?
4. Can I check off tasks in Sheets and they disappear from list?

**If yes to all → MVP is done, ship it!**

---

## 🐛 Common Gotchas

### N8N Workflows
- Test each node individually before connecting
- Use "Execute Node" button to debug
- Check N8N execution logs when something fails
- Telegram Trigger needs webhook URL set up properly

### Google Sheets
- Remember to share Sheet with service account email
- Column names must match exactly in N8N
- Checkbox values are TRUE/FALSE (not 1/0)
- Date format: use ISO string for consistency

### Telegram
- Voice messages auto-transcribe (don't need Whisper API yet!)
- Bot must be started by user first (/start)
- Use BotFather to set commands for autocomplete
- Test both voice AND text input

---

## 📊 Testing Checklist (Before Calling MVP Done)

- [ ] Voice message → task appears in Sheet
- [ ] Text message → task appears in Sheet
- [ ] `/list` shows incomplete tasks only
- [ ] `/suggest` picks highest priority task
- [ ] Checking box in Sheet → task removed from `/list`
- [ ] Reminder saved to Reminders tab
- [ ] Works on iOS Telegram
- [ ] Works on Android Telegram
- [ ] Handles empty/weird messages gracefully
- [ ] No crashes or data loss

---

## 🎨 ADHD-Friendly Reminders

### For the developer (you):
- **One thing at a time:** Finish one workflow before starting next
- **Test immediately:** Don't build all 4 workflows then test
- **Take breaks:** Set timer for 90 min, then step away
- **Celebrate small wins:** First workflow working? That's huge!

### For the product:
- **Reduce friction:** Every click/tap is a barrier
- **Confirm actions:** "Added: X" messages are important
- **Visual feedback:** Emojis help (🔴🟡🟢)
- **Forgiving:** Can always edit in Sheet if voice input wrong

---

## 🔄 Git Workflow

### Before starting work:
```bash
git status
git pull
```

### Commit often:
```bash
git add .
git commit -m "Add todo workflow working"
git push
```

### Good commit messages:
- ✅ "Add N8N workflow for task creation"
- ✅ "Fix: Handle empty voice messages"
- ✅ "Test: Verify Google Sheets integration"
- ❌ "stuff"
- ❌ "wip"
- ❌ "fixed bug"

---

## 📞 When You Need Help

### N8N Issues:
- Check N8N community forum
- N8N docs: https://docs.n8n.io
- Executions tab shows error details

### Telegram Bot Issues:
- Telegram Bot API docs: https://core.telegram.org/bots/api
- Test with @BotFather commands

### Google Sheets Issues:
- Google Sheets API docs
- Check service account permissions
- Verify Sheet is shared with service account

### General:
- Re-read the PRD (you probably forgot something)
- Check Phase 1 guide step-by-step
- Take a break, come back fresh

---

## 💡 Ideas for Later (Brain Dump)

**Don't build now, but save for Phase 2+:**
- Multi-user support (share STEPH with family)
- Voice command: "mark task 3 as done"
- Auto-categorization using LLM
- Integration with calendar
- Recurring tasks
- Task dependencies ("X blocks Y")
- Natural language dates ("next Tuesday")
- Undo command
- Task search
- Stats dashboard

---

## 🎯 The One Rule

**If it's not in the MVP PRD, don't build it yet.**

Focus = shipping something that works today > perfect thing that ships never

---

## 🏆 Definition of Done (MVP)

You can confidently say:
- "I used STEPH for a week"
- "It helped me remember tasks"
- "Voice input felt natural"
- "I checked my Sheet daily"

**Then and only then** → move to Phase 2

---

## 📅 Quick Reference

- **MVP Timeline:** 3 weeks
  - Week 1: Build workflows
  - Week 2: Beta test
  - Week 3: Refine
- **Beta Testers:** 3-5 ADHD folks
- **Success Metric:** Daily usage for 2 weeks
- **Tech Stack:** Telegram + N8N + Google Sheets
- **Hosting:** Existing Hostinger VPS

---

## 🧠 Remember

**This is for people with ADHD (including you!)**
- Keep it simple
- Reduce friction
- Make it fast
- Make it forgiving
- Make it actually helpful

**If STEPH doesn't help YOU, it won't help others.**

Use it yourself first. Daily. For real tasks.

That's the real MVP test.

# Phase 1: Telegram Bot + N8N + Google Sheets
**Get STEPH working TODAY**

## Quick Checklist
- [ ] Create Google Sheet for Todos
- [ ] Create Google Sheet for Reminders
- [ ] Set up Telegram bot with BotFather
- [ ] Connect Telegram to N8N (webhook)
- [ ] Connect N8N to Google Sheets (credentials)
- [ ] Build N8N workflow: Add Todo (writes to Sheet)
- [ ] Build N8N workflow: List Todos (reads from Sheet)
- [ ] Build N8N workflow: Set Reminder (writes to Sheet)
- [ ] Build N8N workflow: What should I work on? (reads from Sheet)
- [ ] Test voice messages in Telegram
- [ ] Test updating tasks directly in Google Sheets
- [ ] Test checking off tasks in Sheets

## Summary
Use Telegram for voice input, Google Sheets as your visual todo list, and N8N to connect them. You can see/edit tasks in Sheets anytime, and add tasks via voice to STEPH. Best of both worlds!

---

## Step 0: Set Up Google Sheets

### Create STEPH Todos Sheet
1. Go to Google Sheets, create new sheet
2. Name it "STEPH - Todos"
3. Add headers in row 1:
   - A1: `Task`
   - B1: `Status`
   - C1: `Priority`
   - D1: `Created`
   - E1: `Category`

4. Format:
   - Column B: Data validation → Checkbox
   - Column C: Dropdown → High, Medium, Low
   - Freeze row 1 (headers)

### Create STEPH Reminders Sheet
1. Create another sheet in same file
2. Name tab "Reminders"
3. Add headers:
   - A1: `Reminder`
   - B1: `When`
   - C1: `Sent`
   - D1: `Created`

4. Format:
   - Column C: Checkbox

### Get Sheet ID
- Look at URL: `https://docs.google.com/spreadsheets/d/[SHEET_ID]/edit`
- Copy the SHEET_ID part - you'll need it for N8N

### Share with N8N
- Click Share
- Add the Google service account email from N8N
- Give "Editor" access

---

## Step 1: Set Up Telegram Bot

### Create Your Bot
1. Open Telegram, search for `@BotFather`
2. Send `/newbot`
3. Name it (e.g., "STEPH Assistant")
4. Get your bot token (looks like `123456:ABC-DEF...`)
5. Save this token - you'll need it for N8N

### Configure Bot Settings
```
/setdescription - "Your ADHD-friendly AI assistant"
/setcommands - Add these:
  todo - Add a task to your list
  list - Show all tasks
  remind - Set a reminder
  suggest - What should I work on?
```

---

## Step 2: Connect Everything to N8N

### Connect Telegram
1. In N8N, create new workflow
2. Add "Telegram Trigger" node
3. Enter your bot token
4. Set to listen for messages

### Connect Google Sheets
1. In N8N, go to Credentials
2. Add "Google Sheets OAuth2 API"
3. Follow auth flow (login with Google)
4. Test connection

---

## N8N Workflows for MVP

### Workflow 1: Add Todo
**Trigger:** Telegram message contains "todo" or "task" or "add"

**Steps:**
1. **Telegram Trigger** → receives message
2. **Function node** → extract task text
   ```javascript
   const message = $input.item.json.message.text;
   const task = message.replace(/todo|task|add/gi, '').trim();
   return { task };
   ```
3. **Google Sheets node** → Append row
   - Operation: Append
   - Sheet: STEPH - Todos
   - Tab: Todos
   - Values:
     - Task: `{{task}}`
     - Status: `FALSE` (unchecked)
     - Priority: `Medium`
     - Created: `{{$now.format('YYYY-MM-DD')}}`
     - Category: (empty)
4. **Telegram node** → send confirmation
   - Text: `✅ Added: {{task}}`

**Test:**
- Send: "todo buy milk"
- Receive: "✅ Added: buy milk"
- Check Google Sheet → new row appears!

---

### Workflow 2: List Todos
**Trigger:** Telegram message = "/list" or "show tasks" or "what are my tasks"

**Steps:**
1. **Telegram Trigger**
2. **Google Sheets node** → Read rows
   - Operation: Get Many
   - Sheet: STEPH - Todos
   - Tab: Todos
   - Return all rows
3. **Function node** → filter unchecked only & format
   ```javascript
   const rows = $input.all();
   const incomplete = rows.filter(r => r.json.Status === false);
   
   let message = "📋 Your tasks:\n\n";
   incomplete.forEach((row, i) => {
     const priority = row.json.Priority === 'High' ? '🔴' : 
                      row.json.Priority === 'Low' ? '🟢' : '🟡';
     message += `${i+1}. ${priority} ${row.json.Task}\n`;
   });
   
   return { message };
   ```
4. **Telegram node** → send list

**Test:**
- Send: "/list"
- Receive:
  ```
  📋 Your tasks:
  
  1. 🟡 Buy milk
  2. 🔴 Call dentist
  3. 🟢 Water plants
  ```

---

### Workflow 3: Set Reminder
**Trigger:** Telegram message contains "remind"

**Steps:**
1. **Telegram Trigger**
2. **Function node** → extract reminder & time
   ```javascript
   const message = $input.item.json.message.text;
   // Simple parsing (can improve later)
   const reminder = message.replace(/remind me to|remind/gi, '').trim();
   return { reminder };
   ```
3. **Google Sheets node** → Append row
   - Sheet: STEPH - Todos
   - Tab: Reminders
   - Values:
     - Reminder: `{{reminder}}`
     - When: (user input - for now, manual in sheet)
     - Sent: `FALSE`
     - Created: `{{$now}}`
4. **Telegram node** → confirmation
   - Text: `⏰ Reminder saved! Set the time in your Google Sheet.`

**Note:** For MVP, you manually set reminder time in Sheet. Phase 2 will parse times automatically.

---

### Workflow 4: What Should I Work On?
**Trigger:** "/suggest" or "what should i do" or "help me decide"

**Steps:**
1. **Telegram Trigger**
2. **Google Sheets node** → Read todos (unchecked only)
3. **Function node** → rank and pick
   ```javascript
   const rows = $input.all();
   const incomplete = rows.filter(r => r.json.Status === false);
   
   // Simple ranking: high priority first, then random
   const high = incomplete.filter(r => r.json.Priority === 'High');
   const med = incomplete.filter(r => r.json.Priority === 'Medium');
   const low = incomplete.filter(r => r.json.Priority === 'Low');
   
   const sorted = [...high, ...med, ...low];
   const suggestion = sorted[0]; // Pick first
   
   const message = `💡 I suggest: ${suggestion.json.Task}\n\nYou have ${incomplete.length - 1} other tasks.`;
   return { message };
   ```
4. **Telegram node** → send suggestion

**Test:**
- Send: "/suggest"
- Receive: "💡 I suggest: Call dentist. You have 2 other tasks."

---

## Using Google Sheets Directly

### View Your Tasks
- Open Google Sheets app/web
- See all tasks in real-time
- Sort by priority, filter by category

### Check Off Tasks
- Tap checkbox in Status column
- Task marked complete
- Next time you "/list", it won't show

### Edit Tasks
- Change priority dropdown
- Edit task text
- Add categories
- All changes sync automatically

### Manual Task Entry
- Type directly in Sheet if you prefer
- Works same as voice input
- No need to always use Telegram

---

## Bonus: Two-Way Sync Ideas (Phase 2)

### N8N can detect Sheet changes:
- Poll Google Sheet every 5 min
- If task checked off → send congrats message
- End of day → count completed tasks, send summary

### Example:
- You check off 3 tasks in Sheets during the day
- At 8pm, STEPH sends: "🎉 You completed 3 tasks today! Nice work!"

---

## Why Google Sheets is Perfect

✅ **Visual** - See everything at a glance
✅ **Free** - No subscription needed
✅ **Familiar** - Everyone knows Sheets
✅ **Flexible** - Customize columns, colors, filters
✅ **Mobile & desktop** - Works everywhere
✅ **Two-way** - Voice to add, manual to edit/check
✅ **Shareable** - Can share with accountability buddy
✅ **No AI competition** - Unlike Notion, Sheets won't try to replace STEPH

---

## Non-MVP Workflow Ideas (Save for Later)

### Completed Task Counter
- Daily N8N scheduled workflow
- Counts checked tasks from today
- Sends summary

### Smart Priority Adjuster
- Tasks older than 3 days → auto-bump priority
- Keeps old tasks from getting lost

### Category Auto-Tagger
- Use LLM to categorize tasks
- "Buy milk" → Category: Shopping
- "Call dentist" → Category: Health

### Recurring Tasks
- Separate "Recurring" tab in Sheet
- N8N copies them to main list on schedule
- "Take meds" appears every day

---

## Estimated Time
- Google Sheets setup: 15 minutes
- Telegram setup: 10 minutes
- N8N connections: 20 minutes
- Build 4 workflows: 2-3 hours
- Testing: 1 hour

**Total: One afternoon and you're using STEPH!**

---

## Example Sheet After a Week

### Todos Tab:
| Task | Status | Priority | Created | Category |
|------|--------|----------|---------|----------|
| Buy milk | ☑ | Medium | Oct 4 | Shopping |
| Call dentist | ☐ | High | Oct 4 | Health |
| Finish report | ☑ | High | Oct 5 | Work |
| Water plants | ☐ | Low | Oct 6 | Home |

### Reminders Tab:
| Reminder | When | Sent | Created |
|----------|------|------|---------|
| Take meds | 8:00 PM daily | ☑ | Oct 4 |
| Team meeting | Oct 10 2PM | ☐ | Oct 6 |

---

## Next Phase
Once this works and you're using it daily, add Phase 2 (Python intelligence) for:
- Automatic time parsing ("tomorrow 3pm" → actual timestamp)
- Smart categorization
- Multi-turn conversations
- Better natural language understanding

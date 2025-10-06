# Phase 2: Python Intelligence Layer
**Make STEPH smarter**

## Quick Checklist
- [ ] Set up Python FastAPI project
- [ ] Create database models (SQLAlchemy)
- [ ] Build intent classification system
- [ ] Add LLM integration for entity extraction
- [ ] Create N8N webhook endpoints
- [ ] Build confirmation handler bot
- [ ] Migrate Telegram to talk to Python (not directly to N8N)
- [ ] Test full flow: Telegram → Python → N8N → Response

## Summary
Add a Python layer between Telegram and N8N that understands natural language better, routes requests intelligently, and handles confirmations. This unlocks more complex commands and better UX.

---

## Why Add This Layer?

**Phase 1 limitations:**
- Hard to handle complex requests ("remind me to call mom tomorrow at 3pm AND add it to my todo list")
- No learning from corrections
- Every workflow needs its own trigger logic
- Can't do multi-turn conversations

**Phase 2 fixes:**
- Smart routing: one message → multiple workflows
- Natural language: "tomorrow 3pm" → actual timestamp
- Confirmations: "Is this right?" before executing
- Context: remember what you were talking about

---

## Architecture

```
Telegram Bot
    ↓
Python FastAPI (STEPH Intelligence Layer)
    ↓ (triggers appropriate workflows)
N8N Workflows
    ↓ (results)
Python FastAPI
    ↓
Telegram Bot (response)
```

---

## Setup

### Project Structure
```
steph-backend/
├── main.py              # FastAPI app
├── models.py            # Database models
├── intent_classifier.py # Keyword + LLM routing
├── nlp_parser.py        # Extract entities (dates, times, etc)
├── n8n_client.py        # Trigger N8N workflows
├── confirmation.py      # Handle ✓/✗ responses
├── database.py          # PostgreSQL connection
└── requirements.txt     # Dependencies
```

### Dependencies
```txt
fastapi
uvicorn
sqlalchemy
psycopg2-binary
python-telegram-bot
openai
python-dateutil
pydantic
```

---

## Core Components

### 1. Intent Classifier
**Purpose:** Figure out what user wants to do

**Keyword Matching (fast, cheap):**
```python
INTENT_KEYWORDS = {
    "add_todo": ["todo", "task", "remember to", "add"],
    "list_todos": ["list", "show tasks", "what tasks"],
    "set_reminder": ["remind", "reminder", "alert"],
    "suggest_task": ["suggest", "what should i", "help me decide"],
    "complete_task": ["done", "finished", "completed"],
}
```

**LLM Fallback (for complex requests):**
```python
# If no keyword match, ask GPT:
prompt = f"User said: '{message}'. What do they want to do? Options: add_todo, set_reminder, list_todos, suggest_task"
intent = call_llm(prompt)
```

---

### 2. Entity Extraction
**Purpose:** Pull out details (what, when, priority)

**Example:**
- Input: "remind me to take meds tomorrow at 8pm"
- Extracted:
  - action: "take meds"
  - time: "2025-10-05 20:00:00"
  - type: "medication"

**Use LLM for this:**
```python
prompt = f"""
Extract entities from: "{message}"
Return JSON:
{{
  "action": "what to do",
  "time": "ISO timestamp or null",
  "priority": "high/medium/low",
  "type": "medication/task/meeting/etc"
}}
"""
```

---

### 3. N8N Client
**Purpose:** Trigger workflows via webhook

```python
def trigger_n8n_workflow(workflow_name, data):
    url = f"https://your-n8n.com/webhook/{workflow_name}"
    response = requests.post(url, json=data)
    return response.json()
```

**Example:**
```python
trigger_n8n_workflow("add-todo", {
    "user_id": 12345,
    "task": "buy milk",
    "priority": "medium"
})
```

---

### 4. Confirmation Handler
**Purpose:** Send ✓/✗ for user to verify

**Flow:**
1. User: "remind me to call mom tomorrow at 3pm"
2. STEPH executes → creates reminder
3. STEPH sends: "Reminder set for Oct 5 at 3pm ✓ ✗"
4. User taps ✗
5. STEPH: "What should I change?"
6. User: "make it 4pm instead"
7. STEPH updates reminder

**Store pending confirmations:**
```python
pending_confirmations[user_id] = {
    "action": "set_reminder",
    "data": {...},
    "executed": True,
    "message_id": 123
}
```

---

## Example Flow

### User: "remind me to take meds tomorrow at 8pm"

**Step 1: Receive in Python**
```python
@app.post("/telegram-webhook")
async def handle_telegram(update: dict):
    message = update["message"]["text"]
    user_id = update["message"]["from"]["id"]
```

**Step 2: Classify Intent**
```python
intent = classify_intent(message)  # → "set_reminder"
```

**Step 3: Extract Entities**
```python
entities = extract_entities(message, intent)
# {
#   "action": "take meds",
#   "time": "2025-10-05 20:00:00",
#   "type": "medication"
# }
```

**Step 4: Trigger N8N**
```python
result = trigger_n8n_workflow("set-reminder", {
    "user_id": user_id,
    **entities
})
```

**Step 5: Send Confirmation**
```python
send_telegram_message(
    user_id,
    f"Reminder set for tomorrow at 8pm ✓ ✗",
    reply_markup={"inline_keyboard": [[
        {"text": "✓", "callback_data": "confirm"},
        {"text": "✗", "callback_data": "reject"}
    ]]}
)
```

---

## Database Schema Updates

### Add confirmations table
```sql
CREATE TABLE confirmations (
  id SERIAL PRIMARY KEY,
  user_id BIGINT,
  action TEXT,
  data JSONB,
  executed BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT NOW(),
  confirmed BOOLEAN DEFAULT NULL
);
```

### Add context table (for multi-turn)
```sql
CREATE TABLE user_context (
  user_id BIGINT PRIMARY KEY,
  last_intent TEXT,
  last_entities JSONB,
  updated_at TIMESTAMP DEFAULT NOW()
);
```

---

## Migration from Phase 1

1. Keep N8N workflows as-is (they still work!)
2. Change Telegram webhook to point to Python (not N8N)
3. Python receives message → routes to appropriate N8N workflow
4. N8N sends result back to Python → Python responds to user

**Nothing breaks, just adds intelligence in the middle!**

---

## Estimated Time
- FastAPI setup: 2 hours
- Intent classification: 3 hours
- Entity extraction: 4 hours
- N8N integration: 2 hours
- Confirmation handler: 3 hours
- Testing/debugging: 4 hours

**Total: 2-3 days of focused work**

---

## Next Phase
Phase 3: Build Flutter app for native mobile experience with better UI/UX.

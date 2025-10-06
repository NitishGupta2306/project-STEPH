# N8N Workflows - STEPH MVP

This folder contains exported N8N workflows for the STEPH MVP.

## Setup

### 1. Prerequisites
- N8N instance running (self-hosted on Hostinger VPS)
- Telegram bot created (@BotFather)
- Google Sheets API credentials

### 2. Import Workflows
1. Open your N8N instance
2. Go to Workflows
3. Click "Import from File"
4. Select JSON file from `workflows/` folder
5. Repeat for each workflow

### 3. Configure Credentials
Each workflow needs:
- **Telegram credentials:** Bot token from @BotFather
- **Google Sheets credentials:** OAuth2 service account

**⚠️ NEVER commit credentials to git!**

## Workflows

### `add-todo.json`
- **Trigger:** Telegram message with "todo" or "task"
- **Action:** Appends task to Google Sheet
- **Response:** Confirmation message

### `list-todos.json`
- **Trigger:** Telegram message "/list" or "show tasks"
- **Action:** Reads unchecked tasks from Sheet
- **Response:** Formatted task list

### `suggest-task.json`
- **Trigger:** Telegram message "/suggest"
- **Action:** Ranks tasks by priority
- **Response:** Suggests highest priority task

### `add-reminder.json`
- **Trigger:** Telegram message with "remind"
- **Action:** Saves reminder to Sheet
- **Response:** Confirmation

## Exporting Workflows

To export a workflow from N8N:
1. Open workflow in N8N
2. Click three-dot menu
3. Select "Download"
4. Save to `workflows/` folder
5. Commit to git

## Testing

Test each workflow individually:
1. Open workflow in N8N
2. Click "Execute Workflow"
3. Send test message to Telegram bot
4. Check execution log for errors
5. Verify Google Sheet updated

## Troubleshooting

**Workflow not triggering:**
- Check Telegram webhook is set up
- Verify bot token is correct
- Test with `/start` command first

**Google Sheets error:**
- Verify Sheet is shared with service account email
- Check column names match exactly
- Ensure Sheet ID is correct

**Execution errors:**
- Check N8N execution log
- Verify all credentials are set
- Test each node individually

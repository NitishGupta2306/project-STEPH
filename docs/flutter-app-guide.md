# Phase 3: Flutter Mobile App
**Polish the experience**

## Quick Checklist
- [ ] Set up Flutter project
- [ ] Design app UI/UX wireframes
- [ ] Build authentication screen
- [ ] Create initial wizard (features + permissions)
- [ ] Implement voice input UI
- [ ] Build task list view with swipe actions
- [ ] Create reminder list view
- [ ] Add confirmation UI (✓/✗ buttons)
- [ ] Connect to STEPH Python API
- [ ] Test on physical iPhone
- [ ] Handle offline mode gracefully
- [ ] Polish animations and transitions
- [ ] Submit to TestFlight for beta

## Summary
Build the native iOS app with beautiful UI, smooth animations, and native voice input. This is the "final form" of STEPH - what users will actually use daily instead of Telegram.

---

## Why Build This?

**Telegram works, but:**
- Not as polished/smooth
- Can't customize UX for ADHD needs
- No native iOS features (widgets, Siri shortcuts)
- Feels like a workaround

**Flutter app gives you:**
- Beautiful, fast animations
- Native voice input (better than Telegram)
- iOS widgets for quick capture
- Siri integration
- Custom gestures (swipe to complete)
- Offline support
- Your own branding

---

## App Structure

```
lib/
├── main.dart                 # App entry
├── screens/
│   ├── auth_screen.dart      # Login
│   ├── wizard_screen.dart    # Initial setup
│   ├── home_screen.dart      # Main dashboard
│   ├── tasks_screen.dart     # Todo list
│   ├── reminders_screen.dart # Reminders
│   └── settings_screen.dart  # Config
├── widgets/
│   ├── voice_button.dart     # Voice input
│   ├── task_card.dart        # Task item
│   ├── confirmation.dart     # ✓/✗ UI
│   └── loading_overlay.dart  # Loading states
├── services/
│   ├── api_service.dart      # Talk to Python backend
│   ├── auth_service.dart     # JWT handling
│   ├── voice_service.dart    # Voice recording
│   └── notification_service.dart # Local notifications
└── models/
    ├── task.dart             # Task model
    ├── reminder.dart         # Reminder model
    └── user.dart             # User model
```

---

## Key Features

### 1. Voice Input (Primary Interface)

**Floating Action Button:**
- Always visible at bottom
- Hold to record, release to send
- Visual feedback (pulsing animation)
- Haptic feedback on start/stop

**Implementation:**
```dart
// Uses speech_to_text package
import 'package:speech_to_text/speech_to_text.dart';

// Or: Record audio → send to STEPH → STEPH uses Whisper
import 'package:record/record.dart';
```

**Flow:**
1. User holds mic button
2. Records audio (show waveform animation)
3. Release → sends to STEPH API
4. Shows loading state
5. STEPH responds → show confirmation

---

### 2. Task List View

**Design:**
- Clean, minimal cards
- Swipe right: mark complete ✓
- Swipe left: delete ✗
- Tap: edit
- Long press: change priority

**Priority colors:**
- High: Red accent
- Medium: Yellow accent
- Low: Gray accent

**Completed tasks:**
- Gray out + strikethrough
- Auto-archive after 24 hours

---

### 3. Initial Wizard

**Screens:**
1. Welcome: "Meet STEPH" + cute animation
2. Features: Carousel of what STEPH can do
3. Permissions: "Set up now or later?"
   - If now: request mic, notifications
   - If later: enable limited mode
4. Quick tutorial: "Try saying: add task to buy milk"

**Keep it SHORT:**
- 3-4 screens max
- Skip button on every screen
- Can't get stuck

---

### 4. Confirmation UI

**When STEPH does something:**
```
┌─────────────────────────────┐
│ ✅ Reminder set for         │
│ Tomorrow at 8pm             │
│                             │
│   ✓ Looks good    ✗ Change │
└─────────────────────────────┘
```

**If user taps ✗:**
- Show text input: "What should I change?"
- Or voice input: "Tell me what to change"
- Update and re-confirm

---

### 5. Home Dashboard

**Quick stats:**
- Tasks today: 3
- Upcoming reminders: 2
- Streak: 🔥 5 days

**Quick actions:**
- Voice input (big button)
- "What should I work on?" button
- Today's tasks (top 3)

**Keep it simple:**
- No clutter
- Fast to load
- Most actions via voice

---

## API Integration

### Connect to Python Backend

```dart
class ApiService {
  final String baseUrl = "https://your-api.com";

  Future<void> sendVoiceMessage(File audioFile) async {
    var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/voice'));
    request.files.add(await http.MultipartFile.fromPath('audio', audioFile.path));
    var response = await request.send();
    // Handle response
  }

  Future<List<Task>> getTasks() async {
    var response = await http.get(Uri.parse('$baseUrl/tasks'));
    // Parse and return tasks
  }
}
```

---

## ADHD-Friendly Design Principles

### 1. Reduce Friction
- Big tap targets (easy to hit)
- Voice as default (no typing)
- Auto-save everything
- No confirmation dialogs (use undo instead)

### 2. Visual Clarity
- High contrast
- Clear typography
- Consistent colors
- Obvious interactive elements

### 3. Gentle Feedback
- Haptics for confirmations
- Smooth animations (not jarring)
- Success states (not just errors)
- Progress indicators

### 4. Forgiveness
- Easy undo
- Can't lose data
- Draft states auto-save
- Offline mode works

---

## iOS-Specific Features

### Widgets
**Home screen widget:**
- Shows top 3 tasks
- Tap to open app
- Updates throughout day

### Siri Shortcuts
- "Hey Siri, add task in STEPH"
- "Hey Siri, what should I work on?"
- "Hey Siri, remind me in STEPH"

### Background Notifications
- Reminder alerts (even if app closed)
- Daily summary notification

---

## Offline Support

**What works offline:**
- View tasks/reminders (cached)
- Add tasks (queued, synced later)
- Mark tasks complete

**What needs connection:**
- Voice input (needs STEPH API)
- "What should I work on?" (AI suggestion)
- Syncing changes

**Sync strategy:**
- Queue actions offline
- Auto-sync when connection returns
- Show sync status indicator

---

## Testing Checklist

- [ ] Voice input works in quiet environment
- [ ] Voice input works with background noise
- [ ] Tasks sync correctly
- [ ] Reminders fire on time
- [ ] Offline mode doesn't crash
- [ ] Animations are smooth (60fps)
- [ ] Works on iPhone SE (small screen)
- [ ] Works on iPhone 15 Pro Max (large screen)
- [ ] Dark mode looks good
- [ ] Battery usage is reasonable

---

## Estimated Time

**MVP Features:**
- Project setup: 2 hours
- Auth + API connection: 4 hours
- Voice input: 6 hours
- Task list view: 8 hours
- Reminder list: 4 hours
- Initial wizard: 4 hours
- Confirmation UI: 3 hours
- Testing/polish: 8 hours

**Total: 3-4 weeks (part-time)**

**With Flutter experience:** 2 weeks
**Learning Flutter fresh:** 4-6 weeks

---

## Launch Strategy

1. **TestFlight Beta** (2 weeks)
   - Invite 5-10 ADHD friends
   - Get feedback on UX
   - Fix critical bugs

2. **Soft Launch** (1 month)
   - App Store release
   - Small ADHD community (Reddit, Discord)
   - Iterate based on feedback

3. **Full Launch**
   - Marketing push
   - Content (blog, videos)
   - Community building

---

## After Launch

**Phase 4 ideas:**
- Android version (Flutter makes this easy!)
- Apple Watch app
- Advanced features (notification filtering, file org)
- Gamification
- Web dashboard
- Team/family sharing

---

## Why This Is Last

By the time you build this, you:
- ✅ Know STEPH works (used Telegram version)
- ✅ Have workflows figured out
- ✅ Understand what features matter
- ✅ Have real usage data
- ✅ Can build exactly what users need

**No guessing, no wasted work!**

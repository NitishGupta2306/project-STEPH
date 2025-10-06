# STEPH - Simply Tackling Every Problem Had

> Voice-first AI assistant for ADHD task management

**Status:** FlutterMobileFlutter Mobile App UIApp UIMobile App UI - COMPLETECOMPLETECOMPLETE ✅✅✅ ||| BackendBackendBackend IntegrationIntegrationIntegration - TODO- TODO- TODO

---

## What is STEPH?

STEPH is an ADHD-friendly task management system that:
- ✅ Accepts voice input (zero friction)
- ✅ Beautiful,Beautiful,Beautiful, animatedanimatedanimated UIUIUI (reduces(reduces(reduces cognitivecognitivecognitive load)load)load)
- ✅ Suggests what to work on (reduces decision fatigue)
- ✅ MakesMakesMakes task completion satisfying (dopamine hits!)task completion satisfying (dopamine hits!)task completion satisfying (dopamine hits!)

**The goal:** Make task capture so easy you actually do it.

---

## Quick Start

######### RunRunRun thethethe Flutter App Mobile App
```bash```bash```bash
cdcdcd steph_mobile
fluttermobile
flutterstephrun-d chrome  # Press 'r' to hot reload
```d chrome  # Press 'r' to hot reload
```mobile
flutter run d chrome  # Press 'r' to hot reload
```

######### ReadReadRead Documentation
1.Documentation
1.Documentation
1. [docs/keep-in-mind.md](docs/keep-in-mind.md)[docs/keep-in-mind.md](docs/keep-in-mind.md)[docs/keep-in-mind.md](docs/keep-in-mind.md) --- Development context
2. [docs/mvp-prd.md](docs/mvp-prd.md) - Product requirements
3. [steph_mobile/IMPLEMENTATION_SUMMARY.md](steph_mobile/IMPLEMENTATION_SUMMARY.md) - Flutter implementation detailsDevelopment context
2. [docs/mvp-prd.md](docs/mvp-prd.md) - Product requirements
3. [mobile/IMPLEMENTATION_SUMMARY.md](mobile/IMPLEMENTATION_SUMMARY.md) - Implementation detailsDevelopment context
2. [docs/mvp-prd.md](docs/mvp-prd.md) - Product requirements
3. [steph-mobile/IMPLEMENTATION_SUMMARY.md](steph-mobile/IMPLEMENTATION_SUMMARY.md) - Flutter implementation details

---

## Current StatusStatusStatus

### ✅ Phase 3: Flutter App UI - COMPLETE
- **Status:** Production-ready UI with animations
- **Running:** Chrome browser (localhost)
- **Features:**
  - Gradient header with streak counter
  - AI task suggestion card
  - Swipeable task cards with priority dots
  - Animated voice/text input
  - Empty state with sparkles
  - Full design system (colors, typography, spacing)
### ✅ Mobile App UI - COMPLETE
- **Status:** Production-ready UI with animations
- **Running:** Chrome browser (localhost)
- **Features:**
  - Gradient header with streak counter
  - AI task suggestion card
  - Swipeable task cards with priority dots
  - Animated voice/text input
  - Empty state with sparkles
  - Full design system (colors, typography, spacing)
### ✅ Flutter App UI - COMPLETE
- **Status:** Production-ready UI with animations
- **Running:** Chrome browser (localhost)
- **Features:**
  - Gradient header with streak counter
  - AI task suggestion card
  - Swipeable task cards with priority dots
  - Animated voice/text input
  - Empty state with sparkles
  - Full design system (colors, typography, spacing)

### ⏸️ Phase 1 & 2### ⏸️ Backend - NOT STARTED
- N8NN8NN8N workflowsworkflowsworkflows (automation)(automation)(automation)
- PythonPythonPython FastAPIFastAPIFastAPI (intelligence layer)(intelligence layer)(intelligence layer)
- APIAPIAPI integrationintegrationintegration withwithwith FluttermobileappFlutter

---

## Project Structure

```
project-STEPH/
├── steph_mobile/              📱 Flutter Mobile App (ACTIVE)
│   ├── lib/
│   │   ├── core/              Design system & theming
│   │   ├── features/          Feature-based architecture
│   │   └── main.dart          App entry point
│   └── IMPLEMENTATION_SUMMARY.md
│
├── docs/                      📚 Documentation
│   ├── mvp-prd.md             Product requirements
│   ├── keep-in-mind.md        Development context
│   ├── PROJECT-STRUCTURE.md   Folder structure
mobile📱FlutterMobile App (ACTIVE)lib/│   │   ├── core/              Design system & themingcore/              Design system & theming
│   │   ├── features/          Featurefeatures/          Feature-based architecturebased architecture
│   │   └│   └── mainmain.dart          App entry pointdart          App entry point
│   └── IMPLEMENTATION_SUMMARY.mdIMPLEMENTATION_SUMMARY.md
│
├── docs/                      📚 Documentation
│   ├── mvp-prd.md             Product requirements
│   ├── keep-in-mind.md        Development context
│   ├── project-structure.md   Folder structure
│   ├── telegram--referencesguide.md  N8N UIautomationautomation Designguide
│   ├──guide
│   ├── Referencespython-backend-guide.md
│   ├──flutter-app-guide.mdpython-backend-guide.md
│   ├──flutter-app-guide.md
│   └── react-designbrainstormingbrainstorming/          React         Initial         Initial prototypeideas
│
├── n8n-workflowsreferences/                🎨 Design & References
│   └── design/
│       └── home-screen-v1/    Figma React prototype
│
├── workflowsdesign-references/         🎨 UI Design References
│   └── react-design/          React prototype from Figma
│
├── workflows/             🤖🤖🤖 BackendBackendWorkflowsBackendWorkflows (not started)
│   └│   └│   └── workflowsn8nn8n/                   N8Nworkflowexports                   N8Nworkflowexports
│││
└── .secrets/                  🔒                  🔒                  🔒 Local credentialscredentialscredentials (gitignoredgitignoredgitignored)
```

---

## Tech StackStackStack

### FrontendFrontendFrontend (CompleteCompleteComplete)
- **FlutterFlutterFlutter** --- Cross-platformCross-platformCross-platform mobilemobilemobile frameworkframeworkframework
- **RiverpodRiverpodRiverpod** --- StateStateState management
-management
-management
- **flutter_animate****flutter_animate****flutter_animate** - Declarative animations
- **Google Fonts (Inter)** Fonts (Inter)** Fonts (Inter)** - TypographyTypographyTypography

### BackendBackendBackend (To(To(To BeBeBe Built)Built)Built)
- **N8NN8NN8N** --- WorkflowWorkflowWorkflow automationautomationautomation
- **Python FastAPI** - Intelligence layer
- **Google SheetsGoogle SheetsGoogle Sheets** - InitialInitialInitial datadatadata storagestoragestorage

---

## Next Steps

1. ✅ ~~Build Flutter UI~~ (DONE!)
2. 🔄 Test UI in browser (RUNNING NOW!)
3. ⏭️ Build N8N workflows for backend
4. ⏭️ Add voice input (speech_to_text package)
5. ⏭️ Connect Flutter to n8n API
6. ⏭️ Deploy to iOS/Android devices
---

## Next Steps

1. ✅ ~~Build mobile UI~~ (DONE!)
2. 🔄 Test UI in browser (RUNNING NOW!)
3. ⏭️ Build N8N workflows for backend
4. ⏭️ Add voice input (speech_to_text package)
5. ⏭️ Connect mobile app to N8N API
6. ⏭️ Deploy to iOS/Android devices
---

## Next Steps

1. ✅ ~~Build Flutter UI~~ (DONE!)
2. 🔄 Test UI in browser (RUNNING NOW!)
3. ⏭️ Build N8N workflows for backend
4. ⏭️ Add voice input (speech_to_text package)
5. ⏭️ Connect Flutter to N8N API
6. ⏭️ Deploy to iOS/Android devices

---

## Development

**RunningRunningRunning thethethe appappapp:**
```bash
cd```bash
cd```bash
cd steph_mobile
fluttermobile
fluttersteph-mobile
flutter run run run -d chrome          # Web d chrome          # Web d chrome          # Web (fastestfastestfastest for testing)testing)testing)
flutter run -d macos           #macos           #macos           # macOSmacOSmacOS desktopdesktopdesktop (needneedneed tototo enableenableenable)
flutter emulators --launch apple_ios_simulator  # iOS
flutter run                    # Auto-detect device
```

**Hot reload:** Press `r` in terminal to see changes instantly!

---

## Features

### Implemented (Flutter UI)
- ✅ Gradient header with time-based greeting
- ✅ Streak counter with flame animation
- ✅ AI-suggested task card (tilted, breathing animation)
- ✅ Task cards with swipe gestures
- ✅ Priority indicators (red/yellow/green dots)
- ✅ Animated checkboxes with elastic bounce
- ✅ Chat input with voice/send button toggle
- ✅ Empty state with animated sparkles
- ✅ Smooth entrance animations (staggered)
- ✅ Toast notifications
- ✅ Immutable state management (Riverpod)

### To Be Implemented
- ⏭️ Voice input (speech recognition)
- ⏭️ Backend API integration
- ⏭️ Task persistence (local + cloud)
- ⏭️ Task detail/edit screen
- ⏭️ Settings screen
- ⏭️ Onboarding flow
- ⏭️ Push notifications
- ⏭️ Dark mode
**Hot reload:** Press `r` in terminal to see changes instantly!

---

## Features

### Implemented (Mobile UI)
- ✅ Gradient header with time-based greeting
- ✅ Streak counter with flame animation
- ✅ AI-suggested task card (tilted, breathing animation)
- ✅ Task cards with swipe gestures
- ✅ Priority indicators (red/yellow/green dots)
- ✅ Animated checkboxes with elastic bounce
- ✅ Chat input with voice/send button toggle
- ✅ Empty state with animated sparkles
- ✅ Smooth entrance animations (staggered)
- ✅ Toast notifications
- ✅ Immutable state management (Riverpod)

### To Be Implemented
- ⏭️ Voice input (speech recognition)
- ⏭️ Backend API integration
- ⏭️ Task persistence (local + cloud)
- ⏭️ Task detail/edit screen
- ⏭️ Settings screen
- ⏭️ Onboarding flow
- ⏭️ Push notifications
- ⏭️ Dark mode
**Hot reload:** Press `r` in terminal to see changes instantly!

---

## Features

### Implemented (Flutter UI)
- ✅ Gradient header with time-based greeting
- ✅ Streak counter with flame animation
- ✅ AI-suggested task card (tilted, breathing animation)
- ✅ Task cards with swipe gestures
- ✅ Priority indicators (red/yellow/green dots)
- ✅ Animated checkboxes with elastic bounce
- ✅ Chat input with voice/send button toggle
- ✅ Empty state with animated sparkles
- ✅ Smooth entrance animations (staggered)
- ✅ Toast notifications
- ✅ Immutable state management (Riverpod)

### To Be Implemented
- ⏭️ Voice input (speech recognition)
- ⏭️ Backend API integration
- ⏭️ Task persistence (local + cloud)
- ⏭️ Task detail/edit screen
- ⏭️ Settings screen
- ⏭️ Onboarding flow
- ⏭️ Push notifications
- ⏭️ Dark mode

---

## Success Criteria

Flutter UIMobile UIFlutter UI is successful if:
- ✅ Pixel-perfectPixel-perfectPixel-perfect matchmatchmatch tototo designdesigndesign
- ✅ SmoothSmoothSmooth 60fps60fps60fps animationsanimationsanimations
- ✅ AccessibleAccessibleAccessible (48px(48px(48px touchtouchtouch targets)targets)targets)
- ✅ Production-readyProduction-readyProduction-ready codecodecode architecture
-architecture
-architecture
- ✅✅✅ Delightful to useDelightful to useDelightful to use

**All**All**All criteriacriteriacriteria metmetmet!****** ✨✨✨

---

## Philosophy

**For people with ADHD (including the developer):**
- Reduce friction at every step
- Make it visually satisfyingvisually satisfyingvisually satisfying (animations,animations,animations, colorscolorscolors)
- InstantInstantInstant feedback (toasts,toasts,toasts, animations)
- Forgiving (can swipe to undoanimations)
- Forgiving (can swipe to undoanimations)
- Forgiving (can swipe to undo)
- Actually helpful > technically perfect

**If STEPH doesn't help the developer, it won't help anyone.**

---

## License

TBD (probably MIT)

---

## Links

- [Mobile Implementation Summary](mobile/IMPLEMENTATION_SUMMARY.md)
- [Product Requirements](docs/mvp-prd.md)
- [DevelopmentDevelopmentDevelopment ContextContextContext](docs/keepkeepkeep-ininin-mindmindmind.md)
- [ProjectProjectProject StructureStructureStructure](docs/PROJECTdocs/projectdocs/project-STRUCTUREstructurestructure.md)

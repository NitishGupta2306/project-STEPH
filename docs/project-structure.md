# Project Structure Overview

```
project-STEPH/
│
├── .gitignore                      ✅ Protects secrets from being committed
├── README.md                       ✅ Main project overview
│
├── .secrets/                       🔒 NOT committed to git
│   └── README.md                   Instructions for storing credentials
│
├── docs/                           📚 All documentation
│   ├── mvp-prd.md                  Product Requirements Document
│   ├── keepkeep-inin-mind.md             Development context & reminders
│   ├── project-structure.md        This file
│   ├── telegram-n8n-guide.md       N8N automation guide
│   ├── python-backend-guide.md     BackendBackend intelligence layer layer
│   ├── flutter-app-guide.md        Flutter mobile app guide
│   ├── steph-name-ideas.md         Project naming brainstorm
│   └── brainstorming/              Initial ideas & decisions
│       ├── braindump.md
│       ├── decisions.md
│       └── todo-list.md
│
├── workflows/                                            🤖 BackendBackend Automation (not started)
│   ├── README.md                   Setup & import instructions
│   └── n8nn8n/                                                N8N workflowworkflow exports (JSON)exports (JSON)
│       └── .gitkeep                (workflows will go here)
│
├── design-referencesreferencesdesign-references/              🎨                     🎨              🎨 UIDesignUI Design&Design ReferencesReferencesReferences
│   └── react-design/               React prototype from Figmadesign/
│       └── home-screen-v1/         Figma React prototypereact-design/               React prototype from Figma
│
└└└── steph-/                                      📱Flutter Mobile AppMobile AppMobile App (ACTIVEACTIVEACTIVE)
    ├── lib/
    │   ├── core/                   Design system & theming
    │   ├── features/               Feature-based architecture
    
    ├── lib/
    │   ├── core/                   Design system & theming
    │   ├── features/               Feature-based architecture
    
    ├── lib/
    │   ├── core/                   Design system & theming
    │   ├── features/               Feature-based architecture
    │   └── main.dart               App entry point
    ├dart               App entry point
    ├dart               App entry point
    ├── pubspec.yaml                Dependenciespubspec.yaml                Dependenciespubspec.yaml                Dependencies
    └── IMPLEMENTATION_SUMMARY.md   Buildmd   Buildmd   Build detailsdetailsdetails
```

------

✅ #### MVP UI - COMPLETECurrent ProductionStatus

⏸️ **N8N Backend - NOT STARTED**
- Need to build automation workflows
- Will connect to Flutter app via API

## Active Development

**Primary folder:**
- `steph_mobile/` - Flutter mobile app (actively running)

**Reference:**
- `design-references/react-design/` - Original React UI prototype

**Documentation:**
- `docs/` - All project documentation
- `steph_mobile/IMPLEMENTATION_SUMMARY.md` - Flutter build details
✅ **Mobile UI - COMPLETE**
- Production-ready Flutter app
- All widgets built with animations
- Running in browser (Chrome)
- Ready for backend integration

⏸️ **Backend - NOT STARTED**
- Need to build N8N workflows
- Need to build Python FastAPI layer
- Will connect to mobile app via API

---

## Active Development

**Primary folder:**
- `mobile/` - Flutter mobile app (actively running)

**Reference:**
- `references/design/home-screen-v1/` - Original React UI prototype

**Documentation:**
- `docs/` - All project documentation
- `mobile/IMPLEMENTATION_SUMMARY.md` - Implementation details

---
✅ **Flutter MVP UI - COMPLETE**
- Production-ready Flutter app
- All widgets built with animations
- Running in browser (Chrome)
- Ready for backend integration

⏸️ **Backend - NOT STARTED**
- Need to build N8N workflows
- Need to build Python FastAPI layer
- Will connect to Flutter app via API

---

## Active Development

**Primary folder:**
- `steph-mobile/` - Flutter mobile app (actively running)

**Reference:**
- `design-references/react-design/` - Original React UI prototype

**Documentation:**
- `docs/` - All project documentation
- `steph-mobile/IMPLEMENTATION_SUMMARY.md` - Flutter build details

---

## Next Steps

1. Test Flutter UI (currently running in Chrome)
2. Build N8N workflows for backend
3. Connect Flutter app to N8N API
4. Add voice input functionality
5. Deploy to mobile devices

---

## Running the App

```bash
cd steph-mobile
flutter run -d chrome    # Run in browser
```

**Hot reload enabled:** Press `r` to reload changes instantly!

---
1. Test mobile UI (currently running in Chrome)
2. Build N8N workflows for backend
3. Connect mobile app to N8N API
4. Add voice input functionality
5. Deploy to mobile devices

---

## Running the App

```bash
cd mobile
flutter run -d chrome    # Run in browser
```

**Hot reload enabled:** Press `r` to reload changes instantly!

---

## Running the App

- `.claude/` folder
- Build artifacts
- `.claude/` folder
- Build artifacts
```bash
cd steph_mobile
flutter run -d chrome    # Runcommit
```

**Hot reload enabled:** Press `r` to reload changes instantly!

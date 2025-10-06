# GitHub Configuration

This folder contains GitHub-specific configuration for CI/CD, issue templates, and automation.

## 📁 Structure

```
.github/
├── PULL_REQUEST_TEMPLATE.md    PR template
├── ISSUE_TEMPLATE/              Issue templates
│   ├── bug.md                   Bug reports
│   ├── feature.md               Feature requests
│   ├── design.md                UI/Design improvements
│   └── config.yml               Template config
├── workflows/                   GitHub Actions
│   ├── file-guards.yml          🚨 Blocks forbidden files
│   ├── flutter-lint.yml         🧹 Linting & formatting
│   ├── flutter-build.yml        🏗️ Build validation
│   └── auto-label.yml           🏷️ Auto-label PRs
├── scripts/                     CI scripts
│   ├── check-forbidden-folders.sh
│   ├── check-secrets.sh
│   └── check-file-names.sh
└── labeler.yml                  Auto-labeling rules
```

## 🔒 File Guards

The `file-guards.yml` workflow runs **first** on every PR and blocks:
- ❌ `.claude/` folder
- ❌ `.secrets/` folder
- ❌ `.DS_Store` files
- ❌ `.env` files
- ❌ Hardcoded API keys/secrets
- ❌ Files with spaces in names

## 🧹 Linting

The `flutter-lint.yml` workflow checks:
- ✅ Code formatting (`dart format`)
- ✅ Static analysis (`flutter analyze`)
- ✅ No deprecated API usage
- ✅ Style guide compliance

**Runs on:** PRs that change files in `mobile/`

## 🏗️ Build Validation

The `flutter-build.yml` workflow:
- ✅ Builds Android APK (debug)
- ✅ Builds iOS app (no code signing)
- ✅ Uploads APK artifact for 7 days

**Runs on:** Pushes to `main` branch

## 🏷️ Auto-Labeling

PRs are automatically labeled based on files changed:
- `mobile` - Changes to Flutter app
- `docs` - Documentation updates
- `ui` - UI/widget changes
- `backend` - Backend/workflow changes
- `ci` - CI/CD changes
- `dependencies` - Dependency updates
- `design` - Design reference updates

## 🚀 Usage

### Running Checks Locally

Before pushing, run checks locally:

```bash
# Check for forbidden files
.github/scripts/check-forbidden-folders.sh

# Check file naming
.github/scripts/check-file-names.sh

# Check for secrets
.github/scripts/check-secrets.sh

# Format code
cd mobile && dart format .

# Analyze code
cd mobile && flutter analyze
```

### Creating a PR

1. Create a branch: `git checkout -b feature/your-feature`
2. Make changes
3. Run local checks (above)
4. Commit: `git commit -m "Add feature"`
5. Push: `git push origin feature/your-feature`
6. Create PR on GitHub
7. CI will run automatically
8. Merge when checks pass ✅

## 📊 CI Workflow Diagram

```
PR Created/Updated
       ↓
   File Guards (30s)
   ├─ Forbidden folders?  ❌ FAIL
   ├─ Bad file names?     ❌ FAIL
   └─ Secrets detected?   ⚠️  WARN
       ↓
   Flutter Lint (1-2 min)
   ├─ Format check        ❌ FAIL
   └─ Analyze             ❌ FAIL
       ↓
   Auto-Label (5s)
   └─ Add labels          ✅
       ↓
   ✅ All checks passed!
       ↓
   Merge to main
       ↓
   Build Check (3-5 min)
   ├─ Build Android APK   ✅
   └─ Build iOS           ✅
```

## 🔧 Maintenance

### Adding New Labels

Edit `.github/labeler.yml`:

```yaml
new-label:
  - path/to/files/**/*
```

### Adding New Checks

Create new workflow in `.github/workflows/`:

```yaml
name: New Check
on:
  pull_request:
    branches: [ main ]
jobs:
  check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Run check
        run: ./script.sh
```

### Updating Flutter Version

Update in all workflow files:

```yaml
- name: Setup Flutter
  uses: subosito/flutter-action@v2
  with:
    flutter-version: '3.35.5'  # Update here
```

## 📚 Resources

- [GitHub Actions Docs](https://docs.github.com/en/actions)
- [Flutter CI/CD](https://docs.flutter.dev/deployment/cd)
- [Labeler Action](https://github.com/actions/labeler)

#!/bin/bash
# Check for forbidden folders that should never be committed

set -e

echo "🔍 Checking for forbidden folders..."

FORBIDDEN_FOLDERS=(
  ".claude"
  ".secrets"
  "node_modules"
)

FOUND_ISSUES=false

for folder in "${FORBIDDEN_FOLDERS[@]}"; do
  if git ls-files | grep -q "^${folder}/"; then
    echo "❌ ERROR: Found tracked files in forbidden folder: ${folder}/"
    echo "   This folder should be in .gitignore"
    git ls-files | grep "^${folder}/" | head -5
    FOUND_ISSUES=true
  fi
done

# Check for .DS_Store files
if git ls-files | grep -q "\.DS_Store"; then
  echo "❌ ERROR: Found .DS_Store files (macOS junk)"
  git ls-files | grep "\.DS_Store"
  FOUND_ISSUES=true
fi

# Check for .env files
if git ls-files | grep -q "\.env$\|\.env\."; then
  echo "❌ ERROR: Found .env files (should not be committed)"
  git ls-files | grep "\.env"
  FOUND_ISSUES=true
fi

if [ "$FOUND_ISSUES" = true ]; then
  echo ""
  echo "❌ Forbidden files/folders detected!"
  echo "   Please remove them and add to .gitignore"
  exit 1
else
  echo "✅ No forbidden folders found"
  exit 0
fi

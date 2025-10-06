#!/bin/bash
# Check file naming conventions

set -e

echo "📝 Checking file naming conventions..."

FOUND_ISSUES=false

# Check for spaces in filenames
if git ls-files | grep -q " "; then
  echo "❌ ERROR: Found files with spaces in names:"
  git ls-files | grep " "
  echo "   Please use kebab-case or snake_case"
  FOUND_ISSUES=true
fi

# Check for uppercase in folder names (except mobile/ios, mobile/android which are platform conventions)
if git ls-files | grep -E "^[^/]*[A-Z]" | grep -v "^mobile/ios/" | grep -v "^mobile/android/" | grep -v "^README" | grep -v "^LICENSE" | grep -v "\.md$" > /dev/null; then
  echo "⚠️  WARNING: Found folders with uppercase letters:"
  git ls-files | grep -E "^[^/]*[A-Z]" | grep -v "^mobile/ios/" | grep -v "^mobile/android/" | grep -v "^README" | grep -v "^LICENSE" | grep -v "\.md$" | cut -d'/' -f1 | sort -u
  echo "   Consider using kebab-case for folder names"
  # This is a warning, not a hard failure
fi

# Check Dart files use snake_case
if git ls-files "mobile/lib/**/*.dart" | grep -v snake_case | grep -E "[A-Z]" > /dev/null; then
  echo "⚠️  WARNING: Dart files should use snake_case:"
  git ls-files "mobile/lib/**/*.dart" | grep -E "[A-Z]"
  # This is a warning, not a hard failure
fi

if [ "$FOUND_ISSUES" = true ]; then
  echo ""
  echo "❌ File naming issues detected!"
  exit 1
else
  echo "✅ File naming looks good"
  exit 0
fi

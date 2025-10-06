#!/bin/bash
# Scan for potential hardcoded secrets

set -e

echo "🔒 Scanning for hardcoded secrets..."

FOUND_ISSUES=false

# Patterns to search for
PATTERNS=(
  "api_key\s*=\s*['\"][^'\"]+['\"]"
  "apiKey\s*:\s*['\"][^'\"]+['\"]"
  "secret\s*=\s*['\"][^'\"]+['\"]"
  "password\s*=\s*['\"][^'\"]+['\"]"
  "token\s*=\s*['\"][^'\"]+['\"]"
  "Bearer [A-Za-z0-9\-\._~\+\/]+=*"
  "https?://[^:]+:[^@]+@"
)

for pattern in "${PATTERNS[@]}"; do
  if git diff --cached --diff-filter=ACM | grep -iE "$pattern" > /dev/null; then
    echo "⚠️  WARNING: Potential secret detected matching pattern: $pattern"
    FOUND_ISSUES=true
  fi
done

# Check for long base64-like strings (potential encoded secrets)
if git diff --cached --diff-filter=ACM | grep -E "['\"][A-Za-z0-9+/]{40,}={0,2}['\"]" > /dev/null; then
  echo "⚠️  WARNING: Found long base64-like string (might be encoded secret)"
  FOUND_ISSUES=true
fi

if [ "$FOUND_ISSUES" = true ]; then
  echo ""
  echo "⚠️  Potential secrets detected in staged changes!"
  echo "   Please review and remove any hardcoded credentials"
  echo "   If this is a false positive, you can proceed with caution"
  exit 1
else
  echo "✅ No obvious secrets detected"
  exit 0
fi

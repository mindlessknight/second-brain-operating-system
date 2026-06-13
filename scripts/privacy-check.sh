#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"

echo "Checking for files that should never be public..."
for forbidden in \
  "vault/.obsidian/workspace.json" \
  "vault/.obsidian/workspace-mobile.json" \
  ".agent-tools" \
  ".claude" \
  ".codex-temp"
do
  if [ -e "$forbidden" ]; then
    echo "Found forbidden path: $forbidden"
    exit 1
  fi
done

echo "Scanning text for common private data patterns..."
if grep -RInE \
  --exclude-dir=.git \
  --exclude='privacy-check.sh' \
  '([A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,})|((\+?1[-. ]?)?\(?[0-9]{3}\)?[-. ]?[0-9]{3}[-. ]?[0-9]{4})|(sk-[A-Za-z0-9_-]{20,})|(api[_-]?key|secret|token|password)[[:space:]]*[:=]|/Users/[A-Za-z0-9._-]+' \
  .
then
  echo "Potential private data found. Review the matches above before publishing."
  exit 1
fi

echo "No obvious private data patterns found."


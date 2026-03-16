#!/bin/bash
# Validate commit message follows conventional commit format
MSG="$1"
PATTERN="^(feat|fix|docs|style|refactor|perf|test|chore|ci)(\(.+\))?: .+"

if echo "$MSG" | grep -qE "$PATTERN"; then
    echo "✅ Commit message is valid"
    exit 0
else
    echo "❌ Invalid commit message format"
    echo "Expected: <type>(<scope>): <description>"
    echo "Example:  feat(auth): add login support"
    exit 1
fi

#!/bin/bash
# validate-bash.sh — PreToolUse hook for the bash tool.
# Blocks dbt commands that target production (--target prod / --target=prod).
INPUT=$(cat)

if echo "$INPUT" | grep -Eq '"command"[[:space:]]*:[[:space:]]*"[^"]*\bdbt\b' \
  && echo "$INPUT" | grep -Eq -- '--target([[:space:]]+|=)prod\b'; then
  echo "Blocked: direct production dbt runs (--target prod) are not allowed. Use the CI/CD pipeline to deploy to production." >&2
  exit 2
fi

exit 0

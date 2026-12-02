#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$HOME/.config/opencode/skills"
COMPANIES=()

while [[ $# -gt 0 ]]; do
  case "$1" in
    --company)
      [[ -n "${2:-}" ]] || { echo "ERROR: --company requires a name" >&2; exit 1; }
      COMPANIES+=("$2")
      shift 2
      ;;
    *)
      echo "Usage: $0 [--company <name>]..." >&2
      exit 1
      ;;
  esac
done

for company in "${COMPANIES[@]}"; do
  [[ -d "$SCRIPT_DIR/company/$company" ]] || { echo "ERROR: Missing directory: company/$company" >&2; exit 1; }
done

mkdir -p "$SKILLS_DIR"
ln -sfn "$SCRIPT_DIR/skills" "$SKILLS_DIR/my-agent-skills"

echo "Linked: $SKILLS_DIR/my-agent-skills → $SCRIPT_DIR/skills"

for company in "${COMPANIES[@]}"; do
  ln -sfn "$SCRIPT_DIR/company/$company" "$SKILLS_DIR/my-agent-skills-$company"
  echo "Linked: $SKILLS_DIR/my-agent-skills-$company → $SCRIPT_DIR/company/$company"
done

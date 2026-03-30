#!/usr/bin/env bash
# PlanOS installer — copies skills and rules into a target project
# Usage:
#   ./install.sh                  # installs into current directory
#   ./install.sh /path/to/project # installs into specified directory
#   ./install.sh --update         # updates an existing installation in current directory

set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MODE="install"
TARGET_DIR=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --update) MODE="update"; shift ;;
    *) TARGET_DIR="$1"; shift ;;
  esac
done

TARGET_DIR="${TARGET_DIR:-$(pwd)}"

SKILLS_SRC="$REPO_DIR/.cursor/skills"
RULES_SRC="$REPO_DIR/.cursor/rules"
SKILLS_DST="$TARGET_DIR/.cursor/skills"
RULES_DST="$TARGET_DIR/.cursor/rules"

echo "PlanOS $MODE → $TARGET_DIR"
echo ""

# Validate source
if [[ ! -d "$SKILLS_SRC" ]]; then
  echo "Error: $SKILLS_SRC not found. Run this script from the cursor-plan-os repo root."
  exit 1
fi

# Create destination directories
mkdir -p "$SKILLS_DST"
mkdir -p "$RULES_DST"
mkdir -p "$TARGET_DIR/plans"

# Copy skills
for skill_dir in "$SKILLS_SRC"/plan-*/; do
  skill_name="$(basename "$skill_dir")"
  dst="$SKILLS_DST/$skill_name"
  if [[ -d "$dst" && "$MODE" == "install" ]]; then
    echo "  skip  $skill_name (already exists — use --update to overwrite)"
  else
    cp -r "${skill_dir%/}" "$SKILLS_DST/"
    echo "  ✓  $skill_name"
  fi
done

# Copy rules
for rule_file in "$RULES_SRC"/*.mdc; do
  rule_name="$(basename "$rule_file")"
  dst="$RULES_DST/$rule_name"
  if [[ -f "$dst" && "$MODE" == "install" ]]; then
    echo "  skip  $rule_name (already exists — use --update to overwrite)"
  else
    cp "$rule_file" "$RULES_DST/"
    echo "  ✓  $rule_name"
  fi
done

echo ""
if [[ "$MODE" == "update" ]]; then
  echo "PlanOS updated. Reload Cursor to pick up changes."
else
  echo "PlanOS installed. Open Cursor in $TARGET_DIR and say: start a new plan for <idea>"
fi

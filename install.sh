#!/usr/bin/env bash
set -euo pipefail

SKILLS_DIR="$(cd "$(dirname "$0")/skills" && pwd)"

echo "Installing skills from $SKILLS_DIR..."

link_skill() {
  local skill="$1"
  local skill_path="$SKILLS_DIR/$skill"
  local skill_name="$(basename "$skill")"
  for target_dir in "$HOME/.agents/skills" "$HOME/.claude/skills"; do
    mkdir -p "$target_dir"
    ln -sfn "$skill_path" "$target_dir/$skill_name"
    echo "Linked $skill -> $target_dir/$skill_name"
  done
}

if [[ $# -gt 0 ]]; then
  # Link specific skill(s) passed as arguments
  for skill in "$@"; do
    if [[ ! -d "$SKILLS_DIR/$skill" ]]; then
      echo "Skill '$skill' not found in $SKILLS_DIR" >&2
      exit 1
    fi
    link_skill "$skill"
  done
else
  # Link all skills (directories containing a SKILL.md)
  for skill_path in "$SKILLS_DIR"/*/; do
    skill="$(basename "$skill_path")"

    echo $skill
    if [[ -f "$skill_path/SKILL.md" ]]; then
      link_skill "$skill"
    fi
  done
fi

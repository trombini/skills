#!/usr/bin/env bash
set -euo pipefail

SKILLS_DIR="$(cd "$(dirname "$0")/skills" && pwd)"

echo "Installing skills from $SKILLS_DIR..."

link_skill() {
  local skill_path="$1"
  local skill_name
  skill_name="$(basename "$skill_path")"
  for target_dir in "$HOME/.agents/skills" "$HOME/.claude/skills"; do
    mkdir -p "$target_dir"
    ln -sfn "$skill_path" "$target_dir/$skill_name"
    echo "Linked $skill_path -> $target_dir/$skill_name"
  done
}

# Resolve a user-provided argument (e.g. "problem-statement" or
# "engineering/problem-statement") to an absolute skill directory.
resolve_skill() {
  local arg="$1"

  # Explicit category/skill path
  if [[ "$arg" == */* ]] && [[ -f "$SKILLS_DIR/$arg/SKILL.md" ]]; then
    echo "$SKILLS_DIR/$arg"
    return 0
  fi

  # Bare skill name: search one level down for a matching directory with SKILL.md
  local matches=()
  while IFS= read -r path; do
    matches+=("$(dirname "$path")")
  done < <(find "$SKILLS_DIR" -mindepth 3 -maxdepth 3 -type f -name SKILL.md -path "*/$arg/SKILL.md")

  if [[ ${#matches[@]} -eq 1 ]]; then
    echo "${matches[0]}"
    return 0
  elif [[ ${#matches[@]} -gt 1 ]]; then
    echo "Ambiguous skill '$arg' — matched: ${matches[*]}" >&2
    return 1
  fi

  echo "Skill '$arg' not found in $SKILLS_DIR" >&2
  return 1
}

if [[ $# -gt 0 ]]; then
  for arg in "$@"; do
    skill_path="$(resolve_skill "$arg")"
    link_skill "$skill_path"
  done
else
  # Link every skill whose directory contains a SKILL.md (one level below category)
  while IFS= read -r skill_md; do
    link_skill "$(dirname "$skill_md")"
  done < <(find "$SKILLS_DIR" -mindepth 3 -maxdepth 3 -type f -name SKILL.md)
fi

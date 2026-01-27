#!/bin/bash
# Install Claude Code skills to ~/.claude/skills/ (available in all projects)

set -e

SKILLS_DIR="$HOME/.claude/skills"
REPO_URL="https://raw.githubusercontent.com/LottePitcher/oss-health-skills/main"

# Skills to install (directory-based structure)
SKILLS=(
  "dependency-extractor"
  "dependency-funding-analysis"
  "project-funding-profile"
)

echo "Installing Claude Code skills to $SKILLS_DIR"
echo ""

for skill in "${SKILLS[@]}"; do
  echo "Installing /$skill..."

  # Create skill directory
  mkdir -p "$SKILLS_DIR/$skill"

  # Download SKILL.md
  curl -fsSL "${REPO_URL}/skills/${skill}/SKILL.md" -o "$SKILLS_DIR/$skill/SKILL.md"

  # Download scripts subdirectory if it exists (dependency-extractor has one)
  if [ "$skill" = "dependency-extractor" ]; then
    mkdir -p "$SKILLS_DIR/$skill/scripts"
    curl -fsSL "${REPO_URL}/skills/${skill}/scripts/extract-sbom-repos.js" -o "$SKILLS_DIR/$skill/scripts/extract-sbom-repos.js"
    echo "  - Installed helper script: extract-sbom-repos.js"
  fi
done

echo ""
echo "Done! Installed ${#SKILLS[@]} skill(s) to $SKILLS_DIR"
echo ""
echo "Available commands:"
for skill in "${SKILLS[@]}"; do
  echo "  /$skill"
done
echo ""
echo "These skills are now available in all your projects."
echo "Start a new Claude Code session to use them."

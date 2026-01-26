#!/bin/bash
# Install Claude Code skills from this repository

set -e

SKILLS_DIR="${HOME}/.claude/skills"
SCRIPTS_DIR="${HOME}/.claude/skills/scripts"
REPO_URL="https://raw.githubusercontent.com/lottepitcher/oss-health-skills/main"

# Create directories if they don't exist
mkdir -p "$SKILLS_DIR"
mkdir -p "$SCRIPTS_DIR"

# List of skills to install
SKILLS=(
  "dependency-funding-analysis.md"
  "dependency-extractor.md"
  "project-funding-profile.md"
)

# List of helper scripts to install
SCRIPTS=(
  "extract-sbom-repos.js"
)

echo "Installing Claude Code skills..."

for skill in "${SKILLS[@]}"; do
  echo "  - Installing $skill"
  curl -fsSL "${REPO_URL}/skills/${skill}" -o "${SKILLS_DIR}/${skill}"
done

echo ""
echo "Installing helper scripts..."

for script in "${SCRIPTS[@]}"; do
  echo "  - Installing $script"
  curl -fsSL "${REPO_URL}/scripts/${script}" -o "${SCRIPTS_DIR}/${script}"
done

echo ""
echo "Done! Installed ${#SKILLS[@]} skill(s) and ${#SCRIPTS[@]} script(s)"
echo ""
echo "Skills directory: ${SKILLS_DIR}"
echo ""
echo "Available skills:"
for skill in "${SKILLS[@]}"; do
  name="${skill%.md}"
  echo "  /${name}"
done
echo ""
echo "Helper scripts installed to: ${SCRIPTS_DIR}"
echo "  Usage: node ~/.claude/skills/scripts/extract-sbom-repos.js <sbom-file>"

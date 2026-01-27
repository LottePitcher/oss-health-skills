# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Claude Code skills repository - a collection of shareable skill files that extend Claude Code's capabilities. Skills are installed as slash commands (e.g., `/dependency-extractor`).

## Project Structure

```
skills/
├── dependency-extractor/
│   ├── SKILL.md              # Main skill file
│   └── scripts/
│       └── extract-sbom-repos.js
├── dependency-funding-analysis/
│   └── SKILL.md
└── project-funding-profile/
    └── SKILL.md
install.sh    # Bash installer for macOS/Linux
install.ps1   # PowerShell installer for Windows
```

## How Skills Work

Each skill is a directory containing a `SKILL.md` file with:
- **YAML frontmatter** - `name`, `description`, and optional `argument-hint`
- **Markdown content** - Instructions that guide Claude's behavior

Skills are installed to `~/.claude/skills/` and become available as slash commands in all projects.

## Available Skills

| Skill | Description |
|-------|-------------|
| `/dependency-extractor` | Extract dependencies from projects/SBOMs, map to GitHub repos |
| `/dependency-funding-analysis` | Analyze funding needs across multiple repos |
| `/project-funding-profile` | Deep-dive funding analysis for a single project |

## Adding a New Skill

1. Create a new directory in `skills/` named after your skill (e.g., `skills/my-skill/`)
2. Create `SKILL.md` inside with frontmatter:
   ```yaml
   ---
   name: my-skill
   description: What this skill does
   argument-hint: <optional-args>
   ---

   # My Skill

   Instructions for Claude...
   ```
3. Add the skill name to the `SKILLS` array in both `install.sh` and `install.ps1`
4. Document the skill in `README.md`

## Installation

Skills are installed to `~/.claude/skills/` (global, available in all projects).

**macOS/Linux:**
```bash
curl -fsSL https://raw.githubusercontent.com/YOUR_USERNAME/oss-health-skills/main/install.sh | bash
```

**Windows (PowerShell):**
```powershell
iwr -useb https://raw.githubusercontent.com/YOUR_USERNAME/oss-health-skills/main/install.ps1 | iex
```

## Local Testing

To test skills locally before pushing to GitHub:

```bash
# Copy a skill to your global skills directory
cp -r skills/dependency-extractor ~/.claude/skills/

# Or on Windows (PowerShell)
Copy-Item -Recurse skills\dependency-extractor $env:USERPROFILE\.claude\skills\
```

Then start a new Claude Code session. The skill should appear when you type `/`.

## Skill Pipelines

Skills can be designed to work together. The current skills form a pipeline:

1. `/dependency-extractor` - Takes a project or SBOM, outputs GitHub repo list
2. `/dependency-funding-analysis` - Takes repo list, analyzes funding needs across all
3. `/project-funding-profile` - Deep-dive on individual high-priority projects

Output format of one skill should match input format expected by the next.

## Cross-Platform Compatibility

Skills should work on both Windows and macOS/Linux. Key considerations:

- **Avoid bash-specific commands** like `base64 -d`, `grep -oP` - use raw GitHub URLs and WebFetch instead
- **Large file parsing** - use Node.js scripts instead of shell tools (jq escaping issues on Windows)
- **GitHub API** - GraphQL queries work consistently across platforms
- **Open Collective data** - always verify via webpage, not JSON API (decimal parsing issues)

## Prerequisites

All skills require the GitHub CLI (`gh`) to be installed and authenticated:
- Install from: https://cli.github.com
- Authenticate with: `gh auth login`

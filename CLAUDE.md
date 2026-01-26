# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Claude Code skills repository - a collection of shareable skill files (prompts) that extend Claude Code's capabilities. Skills are standalone Markdown files that can be invoked as slash commands.

## Project Structure

- `skills/` - Contains skill definition files (Markdown)
- `scripts/` - Contains helper scripts used by skills (JavaScript)
- `install.sh` - Bash installer for macOS/Linux
- `install.ps1` - PowerShell installer for Windows

## How Skills Work

Skills are Markdown files that get installed to the user's local `~/.claude/skills/` directory. Once installed, they can be invoked by filename without the `.md` extension (e.g., `/dependency-funding-analysis`).

Each skill file contains:
- A title/description header
- Usage instructions
- The system prompt that guides Claude's behavior for that skill

## Available Skills

| Skill | Description |
|-------|-------------|
| `/dependency-extractor` | Extract dependencies from projects/SBOMs, map to GitHub repos |
| `/dependency-funding-analysis` | Analyze funding needs across multiple repos |
| `/project-funding-profile` | Deep-dive funding analysis for a single project |

## Helper Scripts

Scripts in `scripts/` provide reusable functionality for skills:

| Script | Purpose |
|--------|---------|
| `extract-sbom-repos.js` | Parse large SBOM files (CycloneDX/SPDX), extract GitHub URLs, filter corporate repos |

Scripts are installed to `~/.claude/skills/scripts/` and can be invoked via Node.js.

## Adding a New Skill

1. Create a new `.md` file in the `skills/` directory
2. Add the filename to the `SKILLS` array in both `install.sh` and `install.ps1`
3. Document the skill in `README.md`

## Adding a New Script

1. Create a new `.js` file in the `scripts/` directory
2. Add the filename to the `SCRIPTS` array in both `install.sh` and `install.ps1`
3. Reference the script in relevant skill files using the installed path: `~/.claude/skills/scripts/`

## Installation Scripts

The install scripts download skills and scripts from GitHub to the user's local `.claude/skills` directory. The GitHub URL in the scripts uses a placeholder `YOUR_USERNAME` that should be replaced with the actual repository owner.

## Skill Pipelines

Skills can be designed to work together. The current skills form a pipeline:

1. `/dependency-extractor` - Takes a project or SBOM, outputs GitHub repo list
2. `/dependency-funding-analysis` - Takes repo list, analyzes funding needs across all
3. `/project-funding-profile` - Deep-dive on individual high-priority projects

Output format of one skill should match input format expected by the next.

## Cross-Platform Compatibility

Skills should work on both Windows and macOS/Linux. Key considerations:

- **Avoid bash-specific commands** like `base64 -d`, `grep -oP` — use raw GitHub URLs and WebFetch instead
- **Large file parsing** — use Node.js scripts instead of shell tools (jq escaping issues on Windows)
- **GitHub API** — GraphQL queries work consistently across platforms
- **Open Collective data** — always verify via webpage, not JSON API (decimal parsing issues)

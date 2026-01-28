# OSS Health Skills

A collection of shareable skills for [Claude Code](https://claude.ai/claude-code) that attempt to analyse the 'health' of open-source projects and dependencies.

## Installation

### macOS / Linux

```bash
curl -fsSL https://raw.githubusercontent.com/LottePitche/oss-health-skills/main/install.sh | bash
```

### Windows (PowerShell)

```powershell
iwr -useb https://raw.githubusercontent.com/LottePitcher/oss-health-skills/main/install.ps1 | iex
```

### Manual Installation

Copy any `.md` file from the `skills/` folder to your local skills directory:

- **macOS/Linux:** `~/.claude/skills/`
- **Windows:** `%USERPROFILE%\.claude\skills\`

## Available Skills

| Skill | Description |
|-------|-------------|
| [Dependency Extractor](skills/dependency-extractor/SKILL.md) | Extract dependencies from projects/SBOMs and map them to GitHub repositories |
| [Dependency Funding Analysis](skills/dependency-funding-analysis/SKILL.md) | Analyze funding needs across multiple GitHub repos to identify maintainers who need support |
| [Project Funding Profile](skills/project-funding-profile/SKILL.md) | Generate a detailed funding profile for a single open source project |

## Usage

Once installed, start Claude Code and describe what you want in natural language. Claude will use the skills automatically.

### Full Pipeline (Recommended)

Extract dependencies and analyze funding needs in one go:

```
Extract the dependencies from this project and analyze their funding needs
```

### Individual Tasks

**Extract dependencies from a project:**
```
What are the dependencies of this project? Map them to their GitHub repositories.
```

**Analyze funding for specific repos:**
```
Analyze the funding status of lodash, express, and chalk - who needs support?
```

**Deep-dive on a single project:**
```
Generate a detailed funding profile for spf13/cobra - maintainer analysis, bus factor, and how to support them
```

### Slash Commands

You can also invoke skills directly with slash commands, for example:

- `/dependency-extractor ./my-project`
- `/dependency-funding-analysis lodash/lodash, expressjs/express`
- `/project-funding-profile {GitHubOrganisation}/{RepositoryName}`

## Contributing

To add a new skill:

1. Create a new folder in `skills/` with the name of the skill
2. Create `SKILL.md` in that new folder
3. Add it to the `SKILLS` array in both `install.sh` and `install.ps1`
4. Update this README

## License

MIT

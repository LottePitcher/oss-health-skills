# Claude Code Skills

A collection of shareable skills for [Claude Code](https://claude.ai/claude-code).

## Installation

### macOS / Linux

```bash
curl -fsSL https://raw.githubusercontent.com/lottepitcher/oss-health-skills/main/install.sh | bash
```

### Windows (PowerShell)

```powershell
iwr -useb https://raw.githubusercontent.com/lottepitcher/oss-health-skills/main/install.ps1 | iex
```

### Manual Installation

Copy any `.md` file from the `skills/` folder to your local skills directory:

- **macOS/Linux:** `~/.claude/skills/`
- **Windows:** `%USERPROFILE%\.claude\skills\`

## Available Skills

| Skill | Command | Description |
|-------|---------|-------------|
| [Dependency Extractor](skills/dependency-extractor.md) | `/dependency-extractor` | Extract dependencies from a project using SBOM tools and map to GitHub repos |
| [Dependency Funding Analysis](skills/dependency-funding-analysis.md) | `/dependency-funding-analysis` | Analyze open source dependencies to identify maintainers who need financial support |

## Usage

Once installed, start Claude Code and use the skill command:

```
> /dependency-extractor ./my-project
```

Then use the extracted repos with funding analysis:

```
> /dependency-funding-analysis lodash/lodash, expressjs/express, chalk/chalk
```

## Contributing

To add a new skill:

1. Create a `.md` file in the `skills/` folder
2. Add it to the `SKILLS` array in both `install.sh` and `install.ps1`
3. Update this README

## License

MIT

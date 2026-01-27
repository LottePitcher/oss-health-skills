# Install Claude Code skills to ~/.claude/skills/ (available in all projects)

$ErrorActionPreference = "Stop"

$SkillsDir = Join-Path $env:USERPROFILE ".claude\skills"
$RepoUrl = "https://raw.githubusercontent.com/LottePitcher/oss-health-skills/main"

# Skills to install (directory-based structure)
$Skills = @(
    "dependency-extractor"
    "dependency-funding-analysis"
    "project-funding-profile"
)

Write-Host "Installing Claude Code skills to $SkillsDir"
Write-Host ""

foreach ($skill in $Skills) {
    Write-Host "Installing /$skill..."

    # Create skill directory
    $skillDir = Join-Path $SkillsDir $skill
    if (-not (Test-Path $skillDir)) {
        New-Item -ItemType Directory -Path $skillDir -Force | Out-Null
    }

    # Download SKILL.md
    $url = "$RepoUrl/skills/$skill/SKILL.md"
    $dest = Join-Path $skillDir "SKILL.md"
    Invoke-WebRequest -Uri $url -OutFile $dest -UseBasicParsing

    # Download scripts subdirectory if it exists (dependency-extractor has one)
    if ($skill -eq "dependency-extractor") {
        $scriptsDir = Join-Path $skillDir "scripts"
        if (-not (Test-Path $scriptsDir)) {
            New-Item -ItemType Directory -Path $scriptsDir -Force | Out-Null
        }

        $scriptUrl = "$RepoUrl/skills/$skill/scripts/extract-sbom-repos.js"
        $scriptDest = Join-Path $scriptsDir "extract-sbom-repos.js"
        Invoke-WebRequest -Uri $scriptUrl -OutFile $scriptDest -UseBasicParsing
        Write-Host "  - Installed helper script: extract-sbom-repos.js"
    }
}

Write-Host ""
Write-Host "Done! Installed $($Skills.Count) skill(s) to $SkillsDir"
Write-Host ""
Write-Host "Available commands:"
foreach ($skill in $Skills) {
    Write-Host "  /$skill"
}
Write-Host ""
Write-Host "These skills are now available in all your projects."
Write-Host "Start a new Claude Code session to use them."

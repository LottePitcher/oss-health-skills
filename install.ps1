# Install Claude Code skills from this repository (Windows PowerShell)

$ErrorActionPreference = "Stop"

$SkillsDir = Join-Path $env:USERPROFILE ".claude\skills"
$ScriptsDir = Join-Path $env:USERPROFILE ".claude\skills\scripts"
$RepoUrl = "https://raw.githubusercontent.com/lottepitcher/oss-health-skills/main"

# Create directories if they don't exist
if (-not (Test-Path $SkillsDir)) {
    New-Item -ItemType Directory -Path $SkillsDir -Force | Out-Null
}
if (-not (Test-Path $ScriptsDir)) {
    New-Item -ItemType Directory -Path $ScriptsDir -Force | Out-Null
}

# List of skills to install
$Skills = @(
    "dependency-funding-analysis.md"
    "dependency-extractor.md"
    "project-funding-profile.md"
)

# List of helper scripts to install
$Scripts = @(
    "extract-sbom-repos.js"
)

Write-Host "Installing Claude Code skills..."

foreach ($skill in $Skills) {
    Write-Host "  - Installing $skill"
    $url = "$RepoUrl/skills/$skill"
    $dest = Join-Path $SkillsDir $skill
    Invoke-WebRequest -Uri $url -OutFile $dest -UseBasicParsing
}

Write-Host ""
Write-Host "Installing helper scripts..."

foreach ($script in $Scripts) {
    Write-Host "  - Installing $script"
    $url = "$RepoUrl/scripts/$script"
    $dest = Join-Path $ScriptsDir $script
    Invoke-WebRequest -Uri $url -OutFile $dest -UseBasicParsing
}

Write-Host ""
Write-Host "Done! Installed $($Skills.Count) skill(s) and $($Scripts.Count) script(s)"
Write-Host ""
Write-Host "Skills directory: $SkillsDir"
Write-Host ""
Write-Host "Available skills:"
foreach ($skill in $Skills) {
    $name = $skill -replace '\.md$', ''
    Write-Host "  /$name"
}
Write-Host ""
Write-Host "Helper scripts installed to: $ScriptsDir"
Write-Host "  Usage: node ~/.claude/skills/scripts/extract-sbom-repos.js <sbom-file>"

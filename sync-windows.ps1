# Syncs the master AGENTS.md in this repo to Windows global config paths
# for both Antigravity and Claude Code, then verifies SHA-256 hashes.

$ErrorActionPreference = "Stop"

$Source = Join-Path $PSScriptRoot "AGENTS.md"
if (-not (Test-Path -LiteralPath $Source)) {
    Write-Error "Master file not found: $Source"
    exit 1
}

$Targets = @(
    (Join-Path $HOME ".gemini\config\AGENTS.md"),
    (Join-Path $HOME ".claude\CLAUDE.md")
)

$SourceHash = (Get-FileHash -LiteralPath $Source -Algorithm SHA256).Hash
Write-Host "Source : $Source"
Write-Host "SHA-256: $SourceHash"
Write-Host ""

$Mismatch = $false

foreach ($Target in $Targets) {
    $ParentDir = Split-Path -Parent $Target
    if (-not (Test-Path -LiteralPath $ParentDir)) {
        New-Item -ItemType Directory -Path $ParentDir -Force | Out-Null
    }

    # Copy rather than symlink on Windows so no Admin / Developer Mode is required.
    Copy-Item -LiteralPath $Source -Destination $Target -Force

    $TargetHash = (Get-FileHash -LiteralPath $Target -Algorithm SHA256).Hash
    Write-Host "Target : $Target"
    Write-Host "SHA-256: $TargetHash"

    if ($TargetHash -ne $SourceHash) {
        Write-Host "STATUS : MISMATCH" -ForegroundColor Red
        $Mismatch = $true
    } else {
        Write-Host "STATUS : OK (matches source)" -ForegroundColor Green
    }
    Write-Host ""
}

if ($Mismatch) {
    Write-Error "One or more synced files did not match the source hash."
    exit 1
}

Write-Host "Windows global agent rules synced and verified."
exit 0

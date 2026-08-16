# 把全局 agent 规则（agents\AGENTS.md）分发到本机四个落点（Windows）。
# 用法：powershell -ExecutionPolicy Bypass -File .\install.ps1  （幂等）
$ErrorActionPreference = "Stop"
$Src = Join-Path $PSScriptRoot "agents\AGENTS.md"

$targets = @(
    (Join-Path $HOME ".dsh\AGENTS.md"),
    (Join-Path $HOME ".codex\AGENTS.md"),
    (Join-Path $HOME ".config\opencode\AGENTS.md"),
    (Join-Path $HOME ".claude\CLAUDE.md")
)

foreach ($t in $targets) {
    $dir = Split-Path $t -Parent
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
    Copy-Item -Force $Src $t
    Write-Host "Synced -> $t"
}
Write-Host "ric rule synced."

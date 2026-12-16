# Groundwork installer — Claude Code (Windows PowerShell)
$ErrorActionPreference = "Stop"

$Src = Split-Path -Parent $MyInvocation.MyCommand.Path
$Dest = Join-Path $env:USERPROFILE ".claude\skills"
$AgentsDest = Join-Path $env:USERPROFILE ".claude\agents"

New-Item -ItemType Directory -Force -Path $Dest | Out-Null
New-Item -ItemType Directory -Force -Path $AgentsDest | Out-Null
Copy-Item -Path (Join-Path $Src "skills\*") -Destination $Dest -Recurse -Force
Copy-Item -Path (Join-Path $Src "agents\*") -Destination $AgentsDest -Recurse -Force

Write-Host "Installed Groundwork skills to $Dest"
Write-Host "Installed Groundwork subagents to $AgentsDest"
Write-Host "Start Claude Code and try: /groundwork or /shape"

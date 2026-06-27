param(
  [string]$ConfigPath = "$env:USERPROFILE\.config\opencode\opencode.json"
)

if (-not (Test-Path $ConfigPath)) {
  Write-Host "ERROR: $ConfigPath not found" -ForegroundColor Red
  exit 1
}

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$backup = "$ConfigPath.gentle-ai-backup"
Copy-Item $ConfigPath $backup -Force

$assignPath = Join-Path $scriptDir "provider\assignments.json"
$injectPath = Join-Path $scriptDir "provider\inject-gentle-ai.js"
$result = node $injectPath $ConfigPath $assignPath "nvidia-nim" 2>&1
if ($LASTEXITCODE -ne 0) {
  Write-Host "ERROR: $result" -ForegroundColor Red
  Copy-Item $backup $ConfigPath -Force
  exit 1
}

Write-Host $result -ForegroundColor Green
Write-Host "Backup: $backup" -ForegroundColor Cyan

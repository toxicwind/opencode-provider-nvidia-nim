param(
  [string]$ApiKey = "",
  [string]$ConfigPath = ""
)

$PROVIDER_ID = "nvidia-nim"
$BASE_URL = "https://integrate.api.nvidia.com/v1"
$ENV_VAR = "NVIDIA_NIM_API_KEY"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

# ── Resolve opencode.json ──
if (-not $ConfigPath) {
  $candidates = @(
    "$env:USERPROFILE\.config\opencode\opencode.json",
    "$env:USERPROFILE\opencode.json",
    Join-Path (Get-Location) "opencode.json"
  )
  foreach ($c in $candidates) {
    if (Test-Path $c) { $ConfigPath = $c; break }
  }
}
if (-not $ConfigPath -or -not (Test-Path $ConfigPath)) {
  Write-Host "ERROR: opencode.json not found. Pass -ConfigPath <path>" -ForegroundColor Red
  exit 1
}

# ── API key ──
if (-not $ApiKey) { $ApiKey = [Environment]::GetEnvironmentVariable($ENV_VAR) }
if (-not $ApiKey) { $ApiKey = Read-Host "Enter your NVIDIA NIM API key (nvapi-...)" }

# ── Validate key ──
Write-Host "Validating API key... " -NoNewline
try {
  $body = '{"model":"meta/llama-3.2-1b-instruct","messages":[{"role":"user","content":"hi"}],"max_tokens":5}'
  Invoke-RestMethod -Uri "$BASE_URL/chat/completions" -Method Post -Body $body -ContentType "application/json" -Headers @{ Authorization = "Bearer $ApiKey" } -TimeoutSec 30 | Out-Null
  Write-Host "OK" -ForegroundColor Green
} catch {
  Write-Host "FAILED" -ForegroundColor Red
  Write-Host "Key rejected or endpoint unreachable: $_" -ForegroundColor Red
  exit 1
}

# ── Back up & inject ──
$backup = "$ConfigPath.backup"
Copy-Item $ConfigPath $backup -Force
Write-Host "Backup: $backup" -ForegroundColor Cyan

$modelsPath = Join-Path $scriptDir "provider\models.json"
$injectPath = Join-Path $scriptDir "provider\inject.js"
$result = node $injectPath $ConfigPath $modelsPath 2>&1
if ($LASTEXITCODE -ne 0) {
  Write-Host "ERROR: $result" -ForegroundColor Red
  Copy-Item $backup $ConfigPath -Force
  exit 1
}
Write-Host $result -ForegroundColor Green

Write-Host ""
Write-Host "=== DONE ===" -ForegroundColor Green
Write-Host "Env var needed: `$$ENV_VAR (or pass -ApiKey on next run)"
Write-Host "Try: `"model`": `"$PROVIDER_ID/deepseek-ai/deepseek-v4-pro`""
Write-Host "gentle-ai: .\install-gentle-ai.ps1"

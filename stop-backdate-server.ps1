$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$pidFile = Join-Path $root 'laravel-backdate.pid'

if (-not (Test-Path $pidFile)) {
  Write-Host 'No PID file found. Laravel backdate server may already be stopped.'
  exit 0
}

$pidValue = (Get-Content -LiteralPath $pidFile -ErrorAction SilentlyContinue | Select-Object -First 1).Trim()
if (-not $pidValue) {
  Remove-Item -LiteralPath $pidFile -Force -ErrorAction SilentlyContinue
  Write-Host 'PID file was empty and has been removed.'
  exit 0
}

$process = Get-Process -Id ([int]$pidValue) -ErrorAction SilentlyContinue
if ($process) {
  Stop-Process -Id $process.Id -Force
  Write-Host "Laravel backdate server stopped (PID $pidValue)."
} else {
  Write-Host "Process $pidValue was not running."
}

Remove-Item -LiteralPath $pidFile -Force -ErrorAction SilentlyContinue

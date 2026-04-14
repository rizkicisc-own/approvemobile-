$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$pidFile = Join-Path $root 'laravel-backdate.pid'

if (Test-Path $pidFile) {
  $existingPid = (Get-Content -LiteralPath $pidFile -ErrorAction SilentlyContinue | Select-Object -First 1).Trim()
  if ($existingPid) {
    $existingProcess = Get-Process -Id ([int]$existingPid) -ErrorAction SilentlyContinue
    if ($existingProcess) {
      Write-Host "Laravel backdate server is already running with PID $existingPid"
      exit 0
    }
  }
  Remove-Item -LiteralPath $pidFile -Force -ErrorAction SilentlyContinue
}

$timestamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$defaultOutLog = Join-Path $root 'laravel-backdate.out.log'
$defaultErrLog = Join-Path $root 'laravel-backdate.err.log'
$outLog = $defaultOutLog
$errLog = $defaultErrLog

if (Test-Path $defaultOutLog) {
  try {
    Remove-Item -LiteralPath $defaultOutLog -Force -ErrorAction Stop
  } catch {
    $outLog = Join-Path $root "laravel-backdate.$timestamp.out.log"
  }
}

if (Test-Path $defaultErrLog) {
  try {
    Remove-Item -LiteralPath $defaultErrLog -Force -ErrorAction Stop
  } catch {
    $errLog = Join-Path $root "laravel-backdate.$timestamp.err.log"
  }
}

$process = Start-Process php `
  -ArgumentList 'artisan','serve','--host=127.0.0.1','--port=8000' `
  -WorkingDirectory $root `
  -RedirectStandardOutput $outLog `
  -RedirectStandardError $errLog `
  -PassThru

Set-Content -LiteralPath $pidFile -Value $process.Id

Start-Sleep -Seconds 3

try {
  $response = Invoke-WebRequest -UseBasicParsing http://127.0.0.1:8000/api/health -TimeoutSec 10
  Write-Host "Laravel backdate server started successfully on http://127.0.0.1:8000"
  Write-Host $response.Content
} catch {
  Write-Warning "Server process started with PID $($process.Id), but health check did not respond yet."
  Write-Warning $_.Exception.Message
}

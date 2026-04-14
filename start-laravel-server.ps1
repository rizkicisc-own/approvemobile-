$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$legacyScript = Join-Path $root 'start-backdate-server.ps1'

if (-not (Test-Path $legacyScript)) {
  throw "Legacy script not found: $legacyScript"
}

& $legacyScript

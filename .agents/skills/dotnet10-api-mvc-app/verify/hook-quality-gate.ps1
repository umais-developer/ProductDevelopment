$workspaceRoot = Resolve-Path (Join-Path $PSScriptRoot "..\..\..\..")
$qualityPath = Join-Path $workspaceRoot ".dotnet10\quality.json"
$logPath = Join-Path $workspaceRoot ".dotnet10\hook.log"

if (-not (Test-Path (Split-Path $logPath))) {
    New-Item -ItemType Directory -Path (Split-Path $logPath) -Force | Out-Null
}

function Write-HookLog {
    param(
        [string]$Step,
        [string]$Status,
        [string]$Details
    )

    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    Add-Content -Path $logPath -Value "$timestamp | $Step | $Status | $Details"
}

if (-not (Test-Path $qualityPath)) {
    Write-HookLog -Step "hook-quality-gate" -Status "skipped" -Details "quality.json not found"
    exit 0
}

try {
    Write-HookLog -Step "hook-quality-gate" -Status "start" -Details "Running quality.ps1"
    & (Join-Path $PSScriptRoot "quality.ps1") $qualityPath
    Write-HookLog -Step "hook-quality-gate" -Status "passed" -Details "quality.ps1 succeeded"
    exit 0
} catch {
    Write-HookLog -Step "hook-quality-gate" -Status "failed" -Details $_.Exception.Message
    Write-Error $_
    exit 2
}

$workspaceRoot = Resolve-Path (Join-Path $PSScriptRoot "..\..\..\..")
$sentinelDir = Join-Path $workspaceRoot "sentinal file"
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

function Resolve-VerifyRoot {
    param(
        [string]$SkillName
    )

    $fallback = Join-Path $workspaceRoot ".agents\skills\dotnet10-api-mvc-app\verify"
    if ([string]::IsNullOrWhiteSpace($SkillName)) {
        return $fallback
    }

    if ($SkillName -like "dotnet10-api-mvc-app*") {
        return $fallback
    }

    $candidate = Join-Path $workspaceRoot ".agents\skills\$SkillName\verify"
    if (Test-Path $candidate) {
        return $candidate
    }

    return $fallback
}

function Invoke-VerifyStep {
    param(
        [string]$Name,
        [string]$Command,
        [string]$Args
    )

    Write-HookLog -Step $Name -Status "start" -Details $Command

    try {
        & $Command $Args
        Write-HookLog -Step $Name -Status "passed" -Details "Completed"
        return $true
    } catch {
        Write-HookLog -Step $Name -Status "failed" -Details $_.Exception.Message
        return $false
    }
}

if (-not (Test-Path $sentinelDir)) {
    Write-HookLog -Step "post-hook" -Status "skipped" -Details "Sentinel directory not found"
    exit 0
}

$sentinels = Get-ChildItem -Path $sentinelDir -Filter "*.json" -File -ErrorAction SilentlyContinue
if (-not $sentinels -or $sentinels.Count -eq 0) {
    Write-HookLog -Step "post-hook" -Status "skipped" -Details "No sentinel files found"
    exit 0
}

$hadFailure = $false

try {
    foreach ($sentinel in $sentinels) {
        Write-HookLog -Step "post-hook" -Status "start" -Details "Processing $($sentinel.Name)"
        $sentinelData = $null

        try {
            $sentinelData = Get-Content -Raw -Path $sentinel.FullName | ConvertFrom-Json
        } catch {
            Write-HookLog -Step "post-hook" -Status "failed" -Details "Invalid JSON in $($sentinel.Name)"
            $hadFailure = $true
            continue
        }

        $skillName = $sentinelData.skillName
        $verifyRoot = Resolve-VerifyRoot -SkillName $skillName

        $architectureOut = Join-Path $workspaceRoot ".dotnet10\architecture-static.json"
        if (-not (Invoke-VerifyStep -Name "architecture-static" -Command (Join-Path $verifyRoot "architecture_static.ps1") -Args $architectureOut)) {
            $hadFailure = $true
        }

        $qualityPath = Join-Path $workspaceRoot ".dotnet10\quality.json"
        if (Test-Path $qualityPath) {
            if (-not (Invoke-VerifyStep -Name "quality" -Command (Join-Path $verifyRoot "quality.ps1") -Args $qualityPath)) {
                $hadFailure = $true
            }
        } else {
            Write-HookLog -Step "quality" -Status "skipped" -Details "quality.json not found"
        }

        $architectureQualityPath = Join-Path $workspaceRoot ".dotnet10\architecture-quality.json"
        if (Test-Path $architectureQualityPath) {
            if (-not (Invoke-VerifyStep -Name "architecture-quality" -Command (Join-Path $verifyRoot "architecture_quality.ps1") -Args $architectureQualityPath)) {
                $hadFailure = $true
            }
        } else {
            Write-HookLog -Step "architecture-quality" -Status "skipped" -Details "architecture-quality.json not found"
        }

        $screenPath = Join-Path $workspaceRoot ".dotnet10\screen.json"
        if (Test-Path $screenPath) {
            if (-not (Invoke-VerifyStep -Name "screen" -Command (Join-Path $verifyRoot "screen.ps1") -Args $screenPath)) {
                $hadFailure = $true
            }
        } else {
            Write-HookLog -Step "screen" -Status "skipped" -Details "screen.json not found"
        }

        $routePath = Join-Path $workspaceRoot ".dotnet10\route.json"
        if (Test-Path $routePath) {
            $schemaCommand = Join-Path $verifyRoot "schema.ps1"
            Write-HookLog -Step "schema-route" -Status "start" -Details $schemaCommand
            try {
                & $schemaCommand "route" $routePath
                Write-HookLog -Step "schema-route" -Status "passed" -Details "Completed"
            } catch {
                Write-HookLog -Step "schema-route" -Status "failed" -Details $_.Exception.Message
                $hadFailure = $true
            }

            if (-not (Invoke-VerifyStep -Name "workspace" -Command (Join-Path $verifyRoot "workspace.ps1") -Args $routePath)) {
                $hadFailure = $true
            }
        } else {
            Write-HookLog -Step "schema-route" -Status "skipped" -Details "route.json not found"
            Write-HookLog -Step "workspace" -Status "skipped" -Details "route.json not found"
        }
    }
}
finally {
    foreach ($sentinel in $sentinels) {
        Remove-Item -Path $sentinel.FullName -Force -ErrorAction SilentlyContinue
    }
    Write-HookLog -Step "post-hook" -Status "cleanup" -Details "Cleared sentinel files"
}

if ($hadFailure) {
    exit 2
}

exit 0

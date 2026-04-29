param(
    [Parameter(Mandatory = $true)]
    [string]$QualityPath
)

$minArchitectureScore = 0.7

if (-not (Test-Path $QualityPath)) {
    Write-Error ("Architecture quality file not found: {0}" -f $QualityPath)
    exit 1
}

$data = Get-Content -Raw -Path $QualityPath | ConvertFrom-Json
$errors = @()

if ($null -eq $data.architecture_score) {
    $errors += "Missing architecture_score"
} elseif (-not ($data.architecture_score -is [double] -or $data.architecture_score -is [float] -or $data.architecture_score -is [int])) {
    $errors += "architecture_score must be a number"
} elseif ($data.architecture_score -lt 0 -or $data.architecture_score -gt 1) {
    $errors += "architecture_score must be between 0 and 1"
} elseif ($data.architecture_score -lt $minArchitectureScore) {
    $errors += ("architecture_score below minimum: {0}" -f $minArchitectureScore)
}

if ($null -eq $data.decision) {
    $errors += "Missing decision"
} elseif ($data.decision.ToLowerInvariant() -ne "pass") {
    $errors += "Architecture quality decision is fail"
}

if ($errors.Count -gt 0) {
    $message = "Architecture quality validation failed:`n" + ($errors -join "`n")
    Write-Error $message
    exit 1
}

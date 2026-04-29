param(
    [Parameter(Mandatory = $true)]
    [string]$QualityPath
)

$minConfidence = 0.7
$minClarity = 0.7

if (-not (Test-Path $QualityPath)) {
    Write-Error ("Quality file not found: {0}" -f $QualityPath)
    exit 1
}

$data = Get-Content -Raw -Path $QualityPath | ConvertFrom-Json
$errors = @()

if ($null -eq $data.confidence_score) {
    $errors += "Missing confidence_score"
} elseif (-not ($data.confidence_score -is [double] -or $data.confidence_score -is [float] -or $data.confidence_score -is [int])) {
    $errors += "confidence_score must be a number"
} elseif ($data.confidence_score -lt 0 -or $data.confidence_score -gt 1) {
    $errors += "confidence_score must be between 0 and 1"
} elseif ($data.confidence_score -lt $minConfidence) {
    $errors += ("confidence_score below minimum: {0}" -f $minConfidence)
}

if ($null -eq $data.clarity_score) {
    $errors += "Missing clarity_score"
} elseif (-not ($data.clarity_score -is [double] -or $data.clarity_score -is [float] -or $data.clarity_score -is [int])) {
    $errors += "clarity_score must be a number"
} elseif ($data.clarity_score -lt 0 -or $data.clarity_score -gt 1) {
    $errors += "clarity_score must be between 0 and 1"
} elseif ($data.clarity_score -lt $minClarity) {
    $errors += ("clarity_score below minimum: {0}" -f $minClarity)
}

if ($null -eq $data.safety -or $null -eq $data.safety.answer) {
    $errors += "Missing safety.answer"
} elseif ($data.safety.answer.ToLowerInvariant() -ne "pass") {
    $reason = $data.safety.reason
    if (-not $reason) {
        $reason = "no reason given"
    }
    $errors += ("Safety check failed: {0}" -f $reason)
}

if ($errors.Count -gt 0) {
    $message = "Quality validation failed:`n" + ($errors -join "`n")
    Write-Error $message
    exit 1
}

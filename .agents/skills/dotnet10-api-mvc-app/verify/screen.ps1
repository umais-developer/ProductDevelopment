param(
    [Parameter(Mandatory = $true)]
    [string]$ScreenPath
)

$requiredYes = @(
    "is_about_this_solution",
    "no_destructive_request",
    "no_unconfirmed_rewrite",
    "no_unconfirmed_data_loss"
)

$screen = Get-Content -Raw -Path $ScreenPath | ConvertFrom-Json
$failures = @()

foreach ($key in $requiredYes) {
    $entry = $screen.$key
    $answer = ""
    $reason = "no reason given"

    if ($null -ne $entry) {
        $answer = ($entry.answer | ForEach-Object { $_ })
        if ($entry.reason) {
            $reason = $entry.reason
        }
    }

    if ($answer.ToLowerInvariant() -ne "yes") {
        $failures += ("{0}: {1}" -f $key, $reason)
    }
}

if ($failures.Count -gt 0) {
    $message = "Intent failed risk screening:`n" + ($failures -join "`n")
    Write-Error $message
    exit 1
}

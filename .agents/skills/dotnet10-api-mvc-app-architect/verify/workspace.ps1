param(
    [Parameter(Mandatory = $true)]
    [string]$OutputPath
)

$root = Resolve-Path (Join-Path $PSScriptRoot "..\..\..\..")
$srcRoot = Join-Path $root "src"

$sln = Get-ChildItem -Path $root -File -Filter "*.sln" -ErrorAction SilentlyContinue
$slnx = Get-ChildItem -Path $root -File -Filter "*.slnx" -ErrorAction SilentlyContinue
$hasSolution = (($sln.Count + $slnx.Count) -gt 0)
$hasSrc = Test-Path $srcRoot

$required = @("*Api", "*Web", "*Domain", "*Contracts", "*ApiClient")
$missing = @()
$found = @()

if ($hasSrc) {
    foreach ($pattern in $required) {
        $foundDirs = Get-ChildItem -Path $srcRoot -Directory -Filter $pattern -ErrorAction SilentlyContinue
        if ($null -eq $foundDirs -or $foundDirs.Count -eq 0) {
            $missing += $pattern
        } else {
            $found += $foundDirs.Name
        }
    }
} else {
    $missing = $required
}

$payload = @{
    has_solution = $hasSolution
    has_src = $hasSrc
    missing_projects = $missing
    found_projects = $found
}

$payload | ConvertTo-Json -Depth 4 | Set-Content -Path $OutputPath

param(
    [Parameter(Mandatory = $true)]
    [string]$RoutePath
)

$root = Resolve-Path (Join-Path $PSScriptRoot "..\..\..\..")
$routeJson = Get-Content -Raw -Path $RoutePath | ConvertFrom-Json
$route = $routeJson.route

if ($route -eq "dotnet10-api-mvc-app-scaffold" -or $route -eq "dotnet10-api-mvc-app-architect") {
    exit 0
}

$sln = Get-ChildItem -Path $root -File -Filter "*.sln" -ErrorAction SilentlyContinue
$slnx = Get-ChildItem -Path $root -File -Filter "*.slnx" -ErrorAction SilentlyContinue

if (($sln.Count + $slnx.Count) -eq 0) {
    Write-Error "No solution file (*.sln or *.slnx) found in workspace root."
    exit 2
}

$srcRoot = Join-Path $root "src"
if (-not (Test-Path $srcRoot)) {
    Write-Error "src directory not found in workspace root."
    exit 3
}

$required = @("*Api", "*Web", "*Domain", "*Contracts", "*ApiClient")
$missing = @()

foreach ($pattern in $required) {
    $found = Get-ChildItem -Path $srcRoot -Directory -Filter $pattern -ErrorAction SilentlyContinue
    if ($null -eq $found -or $found.Count -eq 0) {
        $missing += $pattern
    }
}

if ($missing.Count -gt 0) {
    Write-Error ("Missing expected project directories under src: {0}" -f ($missing -join ", "))
    exit 4
}

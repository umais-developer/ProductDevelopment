param(
    [Parameter(Mandatory = $true)]
    [string]$OutputPath,

    [Parameter(Mandatory = $false)]
    [string]$ProjectRoot
)

$root = if ($ProjectRoot) {
    Resolve-Path $ProjectRoot
} else {
    Resolve-Path (Join-Path $PSScriptRoot "..\..\..\..")
}
$srcRoot = Join-Path $root "src"

$checks = @()

function Add-Check {
    param(
        [string]$Name,
        [bool]$Pass,
        [string]$Details
    )
    $script:checks += [PSCustomObject]@{
        name = $Name
        pass = $Pass
        details = $Details
    }
}

if (-not (Test-Path $srcRoot)) {
    Add-Check -Name "src-root" -Pass $false -Details "src directory not found"
} else {
    Add-Check -Name "src-root" -Pass $true -Details "src directory present"
}

$projects = @()
if (Test-Path $srcRoot) {
    $projects = Get-ChildItem -Path $srcRoot -Recurse -Filter "*.csproj" -ErrorAction SilentlyContinue
}

function Find-Project {
    param(
        [string]$PatternName
    )
    return $projects | Where-Object { $_.Name -match $PatternName } | Select-Object -First 1
}

$apiProj = Find-Project -PatternName "\.Api\.csproj$"
$webProj = Find-Project -PatternName "\.Web\.csproj$"
$domainProj = Find-Project -PatternName "\.Domain\.csproj$"
$contractsProj = Find-Project -PatternName "\.Contracts\.csproj$"
$apiClientProj = Find-Project -PatternName "\.ApiClient\.csproj$"

$apiDetails = if ($apiProj) { $apiProj.FullName } else { "missing" }
$webDetails = if ($webProj) { $webProj.FullName } else { "missing" }
$domainDetails = if ($domainProj) { $domainProj.FullName } else { "missing" }
$contractsDetails = if ($contractsProj) { $contractsProj.FullName } else { "missing" }
$apiClientDetails = if ($apiClientProj) { $apiClientProj.FullName } else { "missing" }

Add-Check -Name "project-api" -Pass ($null -ne $apiProj) -Details $apiDetails
Add-Check -Name "project-web" -Pass ($null -ne $webProj) -Details $webDetails
Add-Check -Name "project-domain" -Pass ($null -ne $domainProj) -Details $domainDetails
Add-Check -Name "project-contracts" -Pass ($null -ne $contractsProj) -Details $contractsDetails
Add-Check -Name "project-apiclient" -Pass ($null -ne $apiClientProj) -Details $apiClientDetails

function Get-ProjectRefs {
    param(
        [string]$ProjectPath
    )
    if (-not $ProjectPath) {
        return @()
    }
    [xml]$xml = Get-Content -Raw -Path $ProjectPath
    $refs = @()
    foreach ($itemGroup in $xml.Project.ItemGroup) {
        foreach ($pr in $itemGroup.ProjectReference) {
            if ($pr.Include) {
                $refs += [System.IO.Path]::GetFileNameWithoutExtension($pr.Include)
            }
        }
    }
    return $refs
}

function Check-Refs {
    param(
        [string]$Name,
        [string]$ProjectPath,
        [string[]]$Require,
        [string[]]$Disallow
    )
    $Require = $Require | Where-Object { $_ }
    $Disallow = $Disallow | Where-Object { $_ }
    $refs = Get-ProjectRefs -ProjectPath $ProjectPath
    foreach ($req in $Require) {
        $has = $refs -contains $req
        Add-Check -Name ("{0}-requires-{1}" -f $Name, $req) -Pass $has -Details ("refs: {0}" -f ($refs -join ", "))
    }
    foreach ($bad in $Disallow) {
        $has = $refs -contains $bad
        Add-Check -Name ("{0}-disallow-{1}" -f $Name, $bad) -Pass (-not $has) -Details ("refs: {0}" -f ($refs -join ", "))
    }
}

$apiName = if ($apiProj) { $apiProj.BaseName } else { $null }
$webName = if ($webProj) { $webProj.BaseName } else { $null }
$domainName = if ($domainProj) { $domainProj.BaseName } else { $null }
$contractsName = if ($contractsProj) { $contractsProj.BaseName } else { $null }
$apiClientName = if ($apiClientProj) { $apiClientProj.BaseName } else { $null }

if ($apiProj) {
    Check-Refs -Name "api" -ProjectPath $apiProj.FullName -Require @($domainName, $contractsName) -Disallow @($webName)
}

if ($webProj) {
    Check-Refs -Name "web" -ProjectPath $webProj.FullName -Require @($apiClientName, $contractsName) -Disallow @($apiName)
}

if ($apiClientProj) {
    Check-Refs -Name "apiclient" -ProjectPath $apiClientProj.FullName -Require @($contractsName) -Disallow @($apiName, $webName, $domainName)
}

if ($domainProj) {
    Check-Refs -Name "domain" -ProjectPath $domainProj.FullName -Require @() -Disallow @($apiName, $webName, $apiClientName, $contractsName)
}

if ($contractsProj) {
    Check-Refs -Name "contracts" -ProjectPath $contractsProj.FullName -Require @() -Disallow @($apiName, $webName, $apiClientName, $domainName)
}

$result = [PSCustomObject]@{
    passed = -not ($checks | Where-Object { -not $_.pass })
    checks = $checks
}

$result | ConvertTo-Json -Depth 6 | Set-Content -Path $OutputPath

if (-not $result.passed) {
    $failed = $checks | Where-Object { -not $_.pass } | ForEach-Object { $_.name }
    Write-Error ("Architecture static checks failed: {0}" -f ($failed -join ", "))
    exit 1
}

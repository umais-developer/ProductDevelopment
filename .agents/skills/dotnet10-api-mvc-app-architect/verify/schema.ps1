param(
    [Parameter(Mandatory = $true)]
    [ValidateSet("intent", "route", "assumptions", "screen", "confirmation")]
    [string]$SchemaName,

    [Parameter(Mandatory = $true)]
    [string]$JsonPath
)

$root = Resolve-Path (Join-Path $PSScriptRoot "..")
$schemaPath = Join-Path $root "schemas\$SchemaName.json"

if (-not (Test-Path $schemaPath)) {
    Write-Error ("Schema not found: {0}" -f $schemaPath)
    exit 1
}

if (-not (Test-Path $JsonPath)) {
    Write-Error ("JSON file not found: {0}" -f $JsonPath)
    exit 1
}

$schema = Get-Content -Raw -Path $schemaPath | ConvertFrom-Json
$data = Get-Content -Raw -Path $JsonPath | ConvertFrom-Json

$errors = @()

foreach ($required in $schema.required) {
    if (-not ($data.PSObject.Properties.Name -contains $required)) {
        $errors += ("Missing required property: {0}" -f $required)
    }
}

foreach ($propertyName in $schema.properties.PSObject.Properties.Name) {
    $propertySchema = $schema.properties.$propertyName

    if ($propertySchema.enum) {
        $value = $data.$propertyName
        if ($null -ne $value -and -not ($propertySchema.enum -contains $value)) {
            $errors += ("Invalid value for {0}: {1}" -f $propertyName, $value)
        }
    }
}

if ($schema.additionalProperties -eq $false) {
    $allowed = @($schema.properties.PSObject.Properties.Name)
    $extras = @($data.PSObject.Properties.Name | Where-Object { $allowed -notcontains $_ })

    if ($extras.Count -gt 0) {
        $errors += ("Unexpected properties: {0}" -f ($extras -join ", "))
    }
}

if ($errors.Count -gt 0) {
    $message = "Schema validation failed for ${SchemaName}:`n" + ($errors -join "`n")
    Write-Error $message
    exit 1
}

function Format-Value {
    param([string]$Kind, [int]$Value)

    $moduleFile = if ($Kind -eq 'json') { 'json.psm1' } else { 'yaml.psm1' }
    $modulePath = Join-Path $PSScriptRoot $moduleFile
    $formatter = Import-Module -Name $modulePath -PassThru -Force
    return & $formatter.ExportedFunctions['Render-Value'] $Value
}

# With ./json.psm1 and ./yaml.psm1 exporting Render-Value:
# Format-Value 'json' 7 -> "7"
# Format-Value 'yaml' 7 -> "7`n"

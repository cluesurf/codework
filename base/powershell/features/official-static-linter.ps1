# Official static linter: PSScriptAnalyzer (Invoke-ScriptAnalyzer -ScriptDefinition $sampleScript)
# Reports PSUseDeclaredVarsMoreThanAssignments for unused `$temp = 5`
# and simplifies redundant `$Flag -eq $true` comparisons.

$sampleScript = @'
function Test-Enabled {
    param([bool]$Flag)
    $temp = 5
    return ($Flag -eq $true)
}
'@

function Test-EnabledClean {
    param([bool]$Flag)
    return $Flag
}

Test-EnabledClean $true
Test-EnabledClean $false

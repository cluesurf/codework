$null = New-Module -Name Csv -ScriptBlock {
    function Format-Row {
        param([string[]]$Values)
        return $Values -join ','
    }
    Export-ModuleMember -Function Format-Row
} | Import-Module -Force

$null = New-Module -Name Tsv -ScriptBlock {
    function Format-Row {
        param([string[]]$Values)
        return $Values -join "`t"
    }
    Export-ModuleMember -Function Format-Row
} | Import-Module -Force

Csv\Format-Row @('a', 'b')
Tsv\Format-Row @('a', 'b')

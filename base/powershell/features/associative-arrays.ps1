function Get-UpdatedScore {
    param([string]$Name)

    $scores = @{
        ada = 95
        lin = 88
        sam = 91
    }
    $scores['lin'] = 92
    return $scores[$Name]
}

Get-UpdatedScore 'lin'
Get-UpdatedScore 'ada'

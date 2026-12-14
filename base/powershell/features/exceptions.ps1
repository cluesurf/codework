function ConvertTo-Positive {
    param([string]$Text)

    $value = [int]::Parse($Text)
    if ($value -le 0) {
        throw [ArgumentOutOfRangeException]::new('Text', "Expected positive integer, got $value")
    }
    return $value
}

function Get-SafePositive {
    param([string]$Text)

    try {
        return ConvertTo-Positive $Text
    }
    catch {
        return 0
    }
}

Get-SafePositive '12'
Get-SafePositive '-4'

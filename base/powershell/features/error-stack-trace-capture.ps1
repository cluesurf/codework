function ConvertTo-Digit {
    param([string]$Text)
    if ($Text -notmatch '^[0-9]$') { throw 'InvalidDigit' }
    return [int]$Text
}

function ConvertTo-Port {
    param([string]$Text)
    return ConvertTo-Digit $Text
}

function Read-Port {
    param([string]$Text)
    try {
        return [PSCustomObject]@{ Ok = $true; Value = (ConvertTo-Port $Text); Trace = $null }
    }
    catch {
        return [PSCustomObject]@{ Ok = $false; Error = $_.Exception.Message; Trace = $_.ScriptStackTrace }
    }
}

Read-Port '8'
Read-Port 'x'

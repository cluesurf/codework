function ConvertTo-Trimmed {
    process { $_.Trim() }
}

function Split-Words {
    process { $_ -split '\s+' }
}

function ConvertTo-TitleWord {
    process { $_.Substring(0, 1).ToUpper() + $_.Substring(1).ToLower() }
}

function Join-Words {
    begin { $collected = [System.Collections.Generic.List[string]]::new() }
    process { $collected.Add($_) }
    end { $collected -join ' ' }
}

' ada lovelace ' |
    ConvertTo-Trimmed |
    Split-Words |
    ConvertTo-TitleWord |
    Join-Words

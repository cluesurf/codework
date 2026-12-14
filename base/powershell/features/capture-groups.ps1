function Format-IsoDate {
    param([string]$DateText)

    if ($DateText -match '^(\d{4})-(\d{2})-(\d{2})$') {
        return "$($Matches[2])/$($Matches[3])/$($Matches[1])"
    }
    throw "Invalid ISO date: $DateText"
}

Format-IsoDate '2026-12-13'
Format-IsoDate '1999-01-05'

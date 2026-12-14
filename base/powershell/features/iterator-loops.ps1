function Get-TotalCharacters {
    param([string[]]$Words = @())

    $total = 0
    foreach ($word in $Words) {
        $total += $word.Length
    }
    return $total
}

Get-TotalCharacters @('ant', 'bear', 'cat')
Get-TotalCharacters @()

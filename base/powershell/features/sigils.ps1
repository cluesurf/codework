function Add-Pair {
    param([int]$Left, [int]$Right)
    return $Left + $Right
}

function Get-SigilSummary {
    $count = 2
    $scores = @(10, 20)
    $meta = @{ active = 1 }

    # The '@' sigil splats an array or hashtable onto a command.
    $pair = @($count, $scores.Length)
    if ($meta['active'] -eq 1) {
        return Add-Pair @pair
    }
    return 0
}

Get-SigilSummary

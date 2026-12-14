function Get-TemperatureTier {
    param([int]$Temperature)

    $tier = ($Temperature -ge 30) ? 'hot' : (($Temperature -ge 15) ? 'mild' : 'cold')
    return $tier
}

Get-TemperatureTier 32
Get-TemperatureTier 20
Get-TemperatureTier 5

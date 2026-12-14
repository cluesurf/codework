class Meters {
    [int]$Value

    Meters([int]$value) {
        $this.Value = $value
    }
}

function Format-WalkDistance {
    param([Meters]$Distance)
    return "$($Distance.Value)m"
}

Format-WalkDistance 5
Format-WalkDistance ([Meters]::new(12))

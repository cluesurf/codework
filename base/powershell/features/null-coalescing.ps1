function Resolve-Timeout {
    param([Nullable[int]]$Timeout)
    return $Timeout ?? 30
}

Resolve-Timeout $null
Resolve-Timeout 0
Resolve-Timeout 10

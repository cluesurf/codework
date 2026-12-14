#Requires AutoHotkey v2.0

Clamp(value, low, high) {
    if value < low {
        return low
    }
    if value > high {
        return high
    }
    return value
}

result := Clamp(15, 0, 10) ; 10

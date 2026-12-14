func clamp(value, low, high) {
    if value < low {
        return low
    }
    if value > high {
        return high
    }
    return value
}

see clamp(-2, 0, 10) + nl
see clamp(15, 0, 10) + nl
see clamp(6, 0, 10) + nl

#Requires AutoHotkey v2.0

ParsePositive(text) {
    value := Integer(text)
    if value <= 0 {
        throw ValueError("Input must be positive: " text)
    }
    return value
}

SafeParse(text) {
    try {
        return ParsePositive(text)
    } catch ValueError {
        return 0
    }
}

fallback := SafeParse("-4") ; 0
parsed := SafeParse("12")   ; 12

Clamp(value: int, low: int, high: int): int {
    if value < low {
        return low
    }
    if value > high {
        return high
    }
    return value
}

export Main(sys: &System): WriteError!void {
    a := Clamp(-5, 0, 10)
    b := Clamp(25, 0, 10)
    c := Clamp(7, 0, 10)
    try sys.Print("{a} {b} {c}\n", (a, b, c))
}

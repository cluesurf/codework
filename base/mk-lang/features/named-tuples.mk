SumPoint(): int {
    point := (x: 3, y: 4)
    by_name := point.x
    (y, ..) := point
    return by_name + y
}

export Main(sys: &System): WriteError!void {
    total := SumPoint()
    try sys.Print("{total}\n", (total))
}

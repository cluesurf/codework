SumPositive(): int {
    items := [3, -1, 4, -2, 5]
    var total := 0
    for item in items {
        if item < 0 {
            continue
        }
        total += item
    }
    return total
}

export Main(sys: &System): WriteError!void {
    total := SumPositive()
    try sys.Print("{total}\n", (total))
}

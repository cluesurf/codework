SumMiddle(): int {
    data := [10, 20, 30, 40, 50]
    middle := data[1..4]
    var total := 0
    for x in middle {
        total += x
    }
    return total
}

export Main(sys: &System): WriteError!void {
    total := SumMiddle()
    try sys.Print("{total}\n", (total))
}

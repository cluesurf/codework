import std.raw

export Main(sys: &System): WriteError!void {
    data := [10, 20, 30, 40, 50]
    middle := data[1..4]
    var total := 0
    for x in middle {
        total += x
    }
    same_addr := raw.Same(raw.Of(&middle[0]), raw.Of(&data[1]))
    try sys.Print("sum={total} same_addr={same_addr}\n", (total, same_addr))
}

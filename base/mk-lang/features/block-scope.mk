RunBlockScope(): (inner_total: int, total: int) {
    total := 10
    var inner_total := 0
    {
        // Mk confines locals to their block and forbids same-function shadowing (E0206).
        scoped_total := 25
        inner_total = scoped_total
    }
    return (inner_total, total)
}

export Main(sys: &System): WriteError!void {
    (inner_total, total) := RunBlockScope()
    try sys.Print("{inner_total} {total}\n", (inner_total, total))
}

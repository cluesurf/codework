export Main(sys: &System): OutOfMemory|WriteError!void {
    label := "pi"
    value := 3.14159
    row := try sys.arena.Fmt("{label:<6} {value:.2}", (label, value))
    try sys.Print("{row}\n", (row))
}

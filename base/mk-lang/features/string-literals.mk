export Main(sys: &System): WriteError!void {
    greeting := "Hello, \"world\"\n"
    ends_with_lf := greeting.EndsWith("\n")
    byte_count := greeting.Len()
    try sys.Print("{greeting}", (greeting))
    try sys.Print("lf={ends_with_lf} len={byte_count}\n", (ends_with_lf, byte_count))
}

NextPort(): int {
    port := 8080
    next_port := port + 1
    // port = 9090 is rejected at compile time (E0404: cannot assign immutable binding).
    return next_port
}

export Main(sys: &System): WriteError!void {
    p := NextPort()
    try sys.Print("{p}\n", (p))
}

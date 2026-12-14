FindCity(code: str): ?str {
    if code == "BKY" {
        return some("Berkeley")
    }
    return none
}

ResolveCity(code: str): str {
    return FindCity(code) else { "unknown" }
}

export Main(sys: &System): WriteError!void {
    a := ResolveCity("BKY")
    b := ResolveCity("ZZZ")
    try sys.Print("{a} {b}\n", (a, b))
}

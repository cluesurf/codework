JoinTwo(
    a: &Arena,
    first: str,
    second: str,
): OutOfMemory!str from a {
    return try a.Fmt("{first}-{second}", (first, second))
}

export Main(sys: &System): OutOfMemory|WriteError!void {
    colors := [
        "red",
        "green",
        "blue",
    ]
    pair := try JoinTwo(sys.arena, colors[0], colors[2])
    try sys.Print("{pair}\n", (pair))
}

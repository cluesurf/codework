FormatStatus(a: &Arena, name: str, unread_count: int): OutOfMemory!str from a {
    return try a.Fmt("Hello, {name} ({unread_count} unread)", (name, unread_count))
}

export Main(sys: &System): OutOfMemory|WriteError!void {
    status := try FormatStatus(sys.arena, "Ada", 3)
    try sys.Print("{status}\n", (status))
}

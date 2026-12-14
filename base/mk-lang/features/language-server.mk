// `mk lsp` serves hover types and go-to-definition spans for every symbol.
// `mk query sig Greet` prints: export Greet(a: &Arena, name: str): OutOfMemory!str from a

/// Greet builds a greeting for the given name.
export Greet(a: &Arena, name: str): OutOfMemory!str from a {
    return try a.Fmt("Hello, {name}!", (name))
}

export Main(sys: &System): OutOfMemory|WriteError!void {
    msg := try Greet(sys.arena, "Ada")
    try sys.Print("{msg}\n", (msg))
}

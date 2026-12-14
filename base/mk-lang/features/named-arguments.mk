Connect(a: &Arena, opts: (host: str, port: u16, tls: bool)): OutOfMemory!str from a {
    scheme := if opts.tls { "https" } else { "http" }
    return try a.Fmt("{scheme}://{host}:{port}", (scheme, host: opts.host, port: opts.port))
}

export Main(sys: &System): OutOfMemory|WriteError!void {
    // Structural record fields bind by name in any order.
    url := try Connect(sys.arena, (tls: true, port: 443, host: "example.com"))
    try sys.Print("{url}\n", (url))
}

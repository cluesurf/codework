error InvalidPort
error OutOfRange

type PortError = InvalidPort | OutOfRange

ParsePort(text: str): PortError!u16 {
    parsed := text.ParseInt() else { fail InvalidPort }
    if parsed < 1 || parsed > 65535 {
        fail OutOfRange
    }
    return Cast[u16](parsed)
}

export Main(sys: &System): WriteError!void {
    for raw in ["8080", "99999", "abc"] {
        port := ParsePort(raw) else e {
            try sys.Print("{raw}: {e}\n", (raw, e))
            continue
        }
        try sys.Print("{raw}: {port}\n", (raw, port))
    }
}

export Main(sys: &System): WriteError!void {
    small: i8 = 127
    port: u16 = 65535
    counter: i64 = 1_000_000_000_000
    s1 := SizeOf[i8]()
    s2 := SizeOf[u16]()
    s3 := SizeOf[i64]()
    try sys.Print("{small} ({s1}B) {port} ({s2}B) {counter} ({s3}B)\n", (small, s1, port, s2, counter, s3))
}

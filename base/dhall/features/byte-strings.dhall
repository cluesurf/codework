-- Bytes literals encode raw octets in hexadecimal (ASCII "PNG" + 0x0A).
let magic
    : Bytes
    = 0x"504e470a"

let octets
    : List Natural
    = [ 0x50, 0x4E, 0x47, 0x0A ]

let byteCount
    : Natural
    = List/length Natural octets

let _ = assert : magic === 0x"504E470A"

let _ = assert : byteCount === 4

in  { magic, octets, byteCount }

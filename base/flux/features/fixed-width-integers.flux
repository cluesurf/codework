import "array"

// Flux integers are fixed-width 64-bit signed (int) and 64-bit unsigned (uint).
small = int(v: 127)
port = uint(v: 65535)
counter = int(v: 1000000000000)

array.from(rows: [
    { small: small, port: port, counter: counter, widthBytes: 8 },
]) |> yield(name: "fixed_ints")

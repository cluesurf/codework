let small: sbyte = 127y
let port: uint16 = 65535us
let counter: int64 = 1_000_000_000_000L

printfn "sbyte:  %d (%d byte)" small sizeof<sbyte>
printfn "uint16: %d (%d bytes)" port sizeof<uint16>
printfn "int64:  %d (%d bytes)" counter sizeof<int64>

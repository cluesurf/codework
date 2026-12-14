let fromBinary = 0b101010
let fromOctal = 0o52
let fromHex = 0x2A

printfn "%d %d %d" fromBinary fromOctal fromHex
printfn "%b" (fromBinary = fromOctal && fromOctal = fromHex && fromHex = 42)

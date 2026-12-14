let fromBinary = 0b101010
let fromOctal = 0o52
let fromHex = 0x2A

assert(fromBinary == 42)
assert(fromOctal == 42)
assert(fromHex == 42)
assert(fromBinary == fromOctal && fromOctal == fromHex)
Console.log((fromBinary, fromOctal, fromHex))

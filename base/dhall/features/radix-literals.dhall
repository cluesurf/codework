-- Natural literals support binary (0b), hexadecimal (0x), and decimal bases.
let binary
    : Natural
    = 0b101010

let hex
    : Natural
    = 0x2A

let decimal
    : Natural
    = 42

let _ = assert : binary === decimal

let _ = assert : hex === decimal

let _ = assert : binary === hex

in  { binary, hex, decimal }

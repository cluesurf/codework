// Binary, octal, and hexadecimal prefixes parse directly to identical integer values.
fromBinary: 0b101010
fromOctal:  0o52
fromHex:    0x2A

allEqual: fromBinary == 42 && fromOctal == 42 && fromHex == 42 // true

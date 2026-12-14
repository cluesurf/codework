#let from-binary = 0b101010
#let from-octal = 0o52
#let from-hex = 0x2A

#assert.eq(from-binary, 42)
#assert.eq(from-octal, 42)
#assert.eq(from-hex, 42)
#assert(from-binary == from-octal and from-octal == from-hex)

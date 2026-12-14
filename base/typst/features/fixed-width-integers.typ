// Typst `int` is 64-bit signed; `to-bytes(size: n)` encodes exact byte widths.
#let small = 127
#let port = 65535
#let counter = 1000000000000

#let int8-bytes = small.to-bytes(size: 1)
#let uint16-bytes = port.to-bytes(size: 2)
#let int64-bytes = counter.to-bytes(size: 8)

#assert.eq(int8-bytes.len(), 1)
#assert.eq(uint16-bytes.len(), 2)
#assert.eq(int64-bytes.len(), 8)

# Nushell's `int` is a fixed-width 64-bit signed integer (8 bytes), and
# binary conversions report exact 1-, 2-, and 8-byte integer widths.
let small: int = 127
let port: int = 65535
let counter: int = 1_000_000_000_000

let int8_bytes = ($small | into binary --compact | bytes length)
let uint16_bytes = ($port | into binary --compact | bytes length)
let int64_bytes = ($counter | into binary | bytes length)

print [
  { kind: "Int8", value: $small, bytes: $int8_bytes }
  { kind: "UInt16", value: $port, bytes: $uint16_bytes }
  { kind: "Int64", value: $counter, bytes: $int64_bytes }
]

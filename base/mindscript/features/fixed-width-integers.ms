let small: Int = 127
let port: Int = 65535
let counter: Int = 1000000000000

# MindScript Int is a fixed 64-bit signed integer (8 bytes)
let byteWidths = { small: 1, port: 2, counter: 8 }
print([small, port, counter, byteWidths])

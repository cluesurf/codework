// Pack exact 1-byte, 2-byte, and 8-byte integer widths into a binary buffer
let small = 127
let port = 65535
let counter = 1000000000000

var buf = ""
buf = write_int8_le(buf, 0, small)
let int8_size = buf.length
buf = write_int16_le(buf, int8_size, port)
let uint16_size = buf.length - int8_size
buf = write_int64_le(buf, buf.length, counter)
let int64_size = buf.length - int8_size - uint16_size

assert int8_size == 1 and uint16_size == 2 and int64_size == 8
print([int8_size, uint16_size, int64_size])

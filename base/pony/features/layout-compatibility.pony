// Pony `struct` types preserve exact declaration order and C ABI alignment
// without an object descriptor header: 1 + 1 + 2 = 4 bytes at offsets 0, 1, 2.
struct PacketHeader
  var header_tag: U8 = 0
  var flags: U8 = 0
  var length: U16 = 0

  new create(header_tag': U8, flags': U8, length': U16) =>
    header_tag = header_tag'
    flags = flags'
    length = length'

actor Main
  new create(env: Env) =>
    let header = PacketHeader(1, 3, 512)
    env.out.print(header.header_tag.string() + ", " + header.flags.string() + ", " + header.length.string())

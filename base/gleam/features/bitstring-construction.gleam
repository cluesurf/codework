import gleam/bit_array

pub fn pack_header(version: Int, flags: Int, length: Int) -> BitArray {
  <<version:4, flags:4, length:8>>
}

pub fn inspect_header() -> #(Int, Int, Int) {
  let header = pack_header(6, 3, 42)
  let assert <<first_byte:8, second_byte:8>> = header
  #(bit_array.bit_size(header), first_byte, second_byte)
}

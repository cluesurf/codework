pub fn decode(packet: BitArray) -> Result(#(Int, Int, Int, Int), Nil) {
  case packet {
    <<version:4, flags:4, length:8, payload:8>> ->
      Ok(#(version, flags, length, payload))
    _ -> Error(Nil)
  }
}

pub fn demo() -> #(
  Result(#(Int, Int, Int, Int), Nil),
  Result(#(Int, Int, Int, Int), Nil),
) {
  #(decode(<<0x63, 0x01, 0xFF>>), decode(<<0x40, 0x02, 0x0A>>))
}

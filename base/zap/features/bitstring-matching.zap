pub struct Packet {
  pub fn parse(packet :: Binary) -> {u8, u8, u8, u8} {
    case packet {
      <<version::4, flags::4, len::8, payload::8>> ->
        {version, flags, len, payload}
    }
  }

  pub fn main(_args :: [String]) -> u8 {
    {v, f, l, p} = parse(<<0x63, 0x01, 0xFF>>)
    "#{v},#{f},#{l},#{p}" |> IO.puts()
    0
  }
}

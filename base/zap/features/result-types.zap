pub struct Ports {
  pub fn parse_port(text :: String) -> Result(u16, String) {
    case Int.parse(text) {
      Ok(n) when n >= 1 and n <= 65535 -> Ok(n)
      Ok(_) -> Err("port out of range")
      Err(_) -> Err("invalid integer")
    }
  }

  pub fn main(_args :: [String]) -> u8 {
    "#{parse_port("8080")}, #{parse_port("0")}" |> IO.puts()
    0
  }
}

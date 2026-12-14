import gleam/int

pub fn parse_port(text: String) -> Result(Int, String) {
  case int.parse(text) {
    Error(_) -> Error("invalid port")
    Ok(port) if port >= 1 && port <= 65_535 -> Ok(port)
    Ok(_) -> Error("out of range")
  }
}

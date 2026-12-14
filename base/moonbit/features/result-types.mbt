fn parse_port(text : String) -> Result[Int, String] {
  let port = @strconv.parse_int(text) catch { _ => return Err("invalid port") }
  if port >= 1 && port <= 65535 {
    Ok(port)
  } else {
    Err("out of range")
  }
}

fn main {
  println(parse_port("8080"))
  println(parse_port("0"))
  println(parse_port("abc"))
}

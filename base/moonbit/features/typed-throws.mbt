suberror PortError {
  Empty
  OutOfRange(Int)
}

fn parse_port(text : String) -> Int raise PortError {
  if text.length() == 0 {
    raise Empty
  }
  let port = @strconv.parse_int(text) catch { _ => raise OutOfRange(-1) }
  if port < 1 || port > 65535 {
    raise OutOfRange(port)
  }
  port
}

fn main {
  let result = try {
    "\{parse_port("8080")}"
  } catch {
    Empty => "empty"
    OutOfRange(n) => "out of range: \{n}"
  }
  println(result)
}

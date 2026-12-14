suberror PortError {
  InvalidPort(String)
  PrivilegedPort(Int)
} derive(Show)

fn parse_port(raw : String) -> Int raise PortError {
  @strconv.parse_int(raw) catch { _ => raise InvalidPort(raw) }
}

fn check_privileged(port : Int) -> Int raise PortError {
  if port < 1024 {
    raise PrivilegedPort(port)
  }
  port
}

fn open_port(raw : String) -> Int raise PortError {
  check_privileged(parse_port(raw))
}

fn main {
  println(try? open_port("8080"))
  println(try? open_port("80"))
}

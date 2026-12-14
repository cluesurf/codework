suberror PortFormatError {
  BadPort(String)
}

fn read_port(text : String) -> Int raise PortFormatError {
  @strconv.parse_int(text) catch { _ => raise BadPort(text) }
}

fn main {
  let ok = try { read_port("8080") } catch { BadPort(_) => -1 }
  let bad = try { read_port("bad") } catch { BadPort(_) => -1 }
  println("\{ok} \{bad}")
}

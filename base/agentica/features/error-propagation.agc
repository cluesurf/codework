def parse_port(raw: String) -> Result[Int]
  port = try raw.to_i
  return error("invalid port") if port < 1 || port > 65535
  ok(port)
end

def check_privileged(port: Int) -> Result[Int]
  return error("privileged port") if port < 1024
  ok(port)
end

def load_port(raw: String) -> Result[Int]
  port = try parse_port(raw)
  check_privileged(port)
end

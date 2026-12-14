def parse_port(text: String) -> Result[Int]
  port = try text.to_i
  return error("port out of range") if port < 1 || port > 65535
  ok(port)
end

def main() -> Void
  case parse_port("8080")
  ok(port) -> puts("ok: #{port}")
  error(e) -> puts("err: #{e.message}")
  end
end

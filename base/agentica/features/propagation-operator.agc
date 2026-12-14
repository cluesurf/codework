def lookup_port(service: String) -> Result[Int]
  return ok(443) if service == "web"
  error("unknown service")
end

def lookup_host(port: Int) -> Result[String]
  return ok("edge.local") if port == 443
  error("unmapped port")
end

def resolve_endpoint(service: String) -> Result[String]
  port = try lookup_port(service)
  host = try lookup_host(port)
  ok("#{host}:#{port}")
end

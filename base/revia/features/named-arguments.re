re 0.1 compact
unit @network

fn @connect(%host: text.utf8, %port: int, %tls: bool) -> text.utf8 {
  %scheme = if %tls { "https" } else { "http" }
  return text.format("{}://{}:{}", %scheme, %host, %port)
}

fn @demo() -> text.utf8 {
  return @connect(tls: true, port: 443, host: "example.com")
}

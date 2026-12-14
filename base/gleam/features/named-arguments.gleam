import gleam/int

pub fn connect(host host: String, port port: Int, tls tls: Bool) -> String {
  let scheme = case tls {
    True -> "https"
    False -> "http"
  }
  scheme <> "://" <> host <> ":" <> int.to_string(port)
}

pub fn demo() -> String {
  connect(tls: True, port: 443, host: "example.com")
}

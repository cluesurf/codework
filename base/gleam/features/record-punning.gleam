pub type Endpoint {
  Endpoint(host: String, port: Int)
}

pub fn round_trip() -> #(String, Int) {
  let host = "api.local"
  let port = 443
  let endpoint = Endpoint(host:, port:)
  let Endpoint(host:, port:) = endpoint
  #(host, port)
}

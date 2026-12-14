primitive Endpoint
  fun connect(host: String, port: U16, tls: Bool): String =>
    let scheme = if tls then "https" else "http" end
    scheme + "://" + host + ":" + port.string()

actor Main
  new create(env: Env) =>
    let url = Endpoint.connect(where tls = true, port = 443, host = "example.com")
    env.out.print(url) // https://example.com:443

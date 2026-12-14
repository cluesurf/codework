#let connect(host: "localhost", port: 80, tls: false) = {
  let scheme = if tls { "https" } else { "http" }
  scheme + "://" + host + ":" + str(port)
}

#let url = connect(tls: true, port: 443, host: "example.com")
#assert.eq(url, "https://example.com:443")

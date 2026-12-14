function connect(host : String, port : int, tls : boolean) : String {
  var scheme = tls ? "https" : "http"
  return "${scheme}://${host}:${port}"
}

var endpoint = connect(:tls = true, :port = 443, :host = "example.com")
print(endpoint)

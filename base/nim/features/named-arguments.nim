proc connect(host: string, port: int, tls: bool): string =
  let scheme = if tls: "https" else: "http"
  scheme & "://" & host & ":" & $port

echo connect(tls = true, port = 443, host = "example.com")

let connect = (~host: string, ~port: int, ~tls: bool): string => {
  let scheme = tls ? "https" : "http"
  `${scheme}://${host}:${Int.toString(port)}`
}

let url = connect(~tls=true, ~port=443, ~host="example.com")
assert(url == "https://example.com:443")
Console.log(url)

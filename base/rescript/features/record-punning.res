type endpoint = {
  host: string,
  port: int,
}

let roundTrip = (): (string, int) => {
  let endpoint = {
    let host = "api.local"
    let port = 443
    {host, port}
  }
  let {host, port} = endpoint
  (host, port)
}

let (resolvedHost, resolvedPort) = roundTrip()
assert(resolvedHost == "api.local" && resolvedPort == 443)
Console.log((resolvedHost, resolvedPort))

let parsePort = (text: string): result<int, string> =>
  switch Int.fromString(text) {
  | None => Error("invalid port")
  | Some(port) if port >= 1 && port <= 65535 => Ok(port)
  | Some(_) => Error("out of range")
  }

assert(parsePort("8080") == Ok(8080))
assert(parsePort("0") == Error("out of range"))
assert(parsePort("abc") == Error("invalid port"))
Console.log((parsePort("8080"), parsePort("0"), parsePort("abc")))

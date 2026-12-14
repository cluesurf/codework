proc connect(host: string, port: int, tls: bool): string {
  const scheme = if tls then "https" else "http";
  return scheme + "://" + host + ":" + port: string;
}

const url = connect(tls = true, port = 443, host = "example.com");
assert(url == "https://example.com:443");
writeln(url);

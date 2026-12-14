function connect(host: string, port: int, tls: bool = false) -> string {
  let scheme = if (tls) { "https" } else { "http" };
  `${scheme}://${host}:${port}`
}

function main() -> void {
  let url = connect(tls: true, port: 443, host: "example.com");
  log.info(url);
}

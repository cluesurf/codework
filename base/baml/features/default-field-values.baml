class ServerOptions {
  host: string = "localhost"
  port: int = 8080
  tls: bool = false
}

function main() -> void {
  let custom = ServerOptions { port: 9000 };
  log.info(`${custom.host}:${custom.port} tls=${custom.tls}`);
}

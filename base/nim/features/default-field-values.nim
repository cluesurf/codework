type
  ServerOptions = object
    host: string = "localhost"
    port: int = 8080
    tls: bool = false

let options = ServerOptions(port: 9000)
echo options.host, " ", options.port, " ", options.tls

schema ServerOptions:
    host: str = "localhost"
    port: int = 8080
    tls: bool = False

options = ServerOptions {
    port = 9000
}

assert options.host == "localhost"
assert options.port == 9000
assert options.tls == False

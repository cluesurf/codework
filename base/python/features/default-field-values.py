from dataclasses import dataclass


@dataclass
class ServerOptions:
    host: str = "localhost"
    port: int = 8080
    tls: bool = False


options = ServerOptions(port=9000)
print(options)

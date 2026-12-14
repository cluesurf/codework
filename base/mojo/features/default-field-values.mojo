struct ServerOptions(Copyable, Movable):
    var host: String
    var port: Int
    var tls: Bool

    fn __init__(
        out self,
        host: String = "localhost",
        port: Int = 8080,
        tls: Bool = False,
    ):
        self.host = host
        self.port = port
        self.tls = tls


fn main():
    var options = ServerOptions(port=9000)
    print(options.host, options.port, options.tls)

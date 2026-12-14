struct ServerOptions {
    var host: String = "localhost"
    var port: Int = 8080
    var tls: Bool = false
}

let options = ServerOptions(port: 9000)
print(options.host, options.port, options.tls)

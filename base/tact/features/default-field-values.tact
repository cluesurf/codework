struct ServerOptions {
    host: String = "localhost";
    port: Int as uint16 = 8080;
    tls: Bool = false;
}

fun customOptions(): ServerOptions {
    return ServerOptions{ port: 9000 };
}

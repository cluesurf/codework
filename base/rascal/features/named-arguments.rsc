module NamedArgs

str connect(str host = "localhost", int port = 80, bool tls = false) {
    str scheme = tls ? "https" : "http";
    return "<scheme>://<host>:<port>";
}

str demoConnect() {
    return connect(tls = true, port = 443, host = "example.com");
}

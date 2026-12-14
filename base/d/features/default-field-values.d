import std.stdio : writeln;

struct ServerOptions {
    string host = "localhost";
    ushort port = 8080;
    bool tls = false;
}

void main() {
    ServerOptions options = { port: 9000 };
    writeln(options.host, " ", options.port, " ", options.tls);
}

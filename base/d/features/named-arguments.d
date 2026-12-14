import std.format : format;
import std.stdio : writeln;

string connect(string host, int port, bool tls) {
    string scheme = tls ? "https" : "http";
    return format("%s://%s:%d", scheme, host, port);
}

void main() {
    writeln(connect(tls: true, port: 443, host: "example.com"));
}

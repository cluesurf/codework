import std.stdio : writeln;

void main() {
    immutable int port = 8080;
    int nextPort = port + 1;
    // port = 9090; // compile error: cannot modify immutable expression port
    writeln(nextPort);
}

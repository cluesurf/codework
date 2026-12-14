import std.stdio : writeln;

int lookupPort(string service) {
    int[string] ports = [
        "http": 80,
        "https": 443,
        "ssh": 22,
    ];
    return ports[service];
}

void main() {
    writeln(lookupPort("https"), " ", lookupPort("ssh"));
}

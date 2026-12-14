import std.stdio : writeln;

struct Unit {}

Unit recordPing() {
    return Unit();
}

bool verifyUnit() {
    auto done = recordPing();
    return done == Unit();
}

void main() {
    writeln(verifyUnit());
}

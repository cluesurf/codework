import std.stdio : writeln;

string displayName(string nickname) {
    return nickname is null ? "guest" : nickname;
}

void main() {
    string nickname = null;
    writeln(displayName(nickname));
    writeln(displayName("Ada"));
}

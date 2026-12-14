import std.stdio : writeln;

string platformSeparator() {
    version (Windows) {
        return "\\";
    } else {
        return "/";
    }
}

void main() {
    writeln(platformSeparator());
}

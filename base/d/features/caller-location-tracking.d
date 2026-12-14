import std.conv : text;
import std.stdio : writeln;

string assertPositive(int n, string file = __FILE__, size_t line = __LINE__) {
    assert(n > 0, text("expected positive integer at ", file, ":", line));
    return text(file, ":", line);
}

void main() {
    writeln(assertPositive(5));
}

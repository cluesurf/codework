import std.stdio : writeln;
import std.string : splitLines;

enum string address = "Line 1
Line 2";

void main() {
    auto lines = splitLines(address);
    writeln(lines.length);
}

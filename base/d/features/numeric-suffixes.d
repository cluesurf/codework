import std.stdio : writeln;

void main() {
    ubyte small = 255u;
    auto wide = 1000L;
    auto ratio = 0.5f;
    writeln(small.sizeof, " ", wide.sizeof, " ", ratio.sizeof);
}

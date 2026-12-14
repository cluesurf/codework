import std.stdio : writeln;

extern (C) int abs(int value) nothrow @nogc;

void main() {
    writeln(abs(-42), " ", abs(17));
}

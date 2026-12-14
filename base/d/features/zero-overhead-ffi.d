import std.stdio : writeln;

extern (C) double hypot(double x, double y) nothrow @nogc;

void main() {
    writeln(hypot(3.0, 4.0), " ", hypot(5.0, 12.0));
}

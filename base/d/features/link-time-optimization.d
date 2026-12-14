// Build across translation units with whole-program LTO:
// ldc2 -O3 -flto=full math_unit.d main_unit.d -of=app
import std.stdio : writeln;

int doubleValue(int x) pure nothrow @nogc @safe {
    return x * 2;
}

void main() {
    writeln(doubleValue(21));
}

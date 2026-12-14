import std.stdio : writeln;

ulong factorial(ulong n) pure nothrow @nogc @safe {
    ulong result = 1;
    for (ulong i = 2; i <= n; i++) {
        result *= i;
    }
    return result;
}

enum ulong FACT_6 = factorial(6);
static assert(FACT_6 == 720);

void main() {
    writeln(FACT_6);
}

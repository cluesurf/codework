// Build a fully statically linked executable:
// ldc2 -O3 -static single-static-binary-distribution.d -of=hello && ./hello
import std.stdio : writeln;

void main() {
    writeln("Hello, Ada!");
}

// Compile directly to a standalone native binary:
// ldc2 -O3 native-compilation.d -of=hello && ./hello
import std.stdio : writeln;

void main() {
    writeln("Hello, Ada!");
}

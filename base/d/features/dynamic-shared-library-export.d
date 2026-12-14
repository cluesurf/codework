// Build as a shared library:
// ldc2 -shared -fPIC dynamic-shared-library-export.d -of=libmathops.so
export extern (C) int multiplyValues(int a, int b) nothrow @nogc {
    return a * b;
}

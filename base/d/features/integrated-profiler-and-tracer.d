// Run with the built-in compiler profiler (writes trace.log):
// dmd -profile -run integrated-profiler-and-tracer.d
import std.stdio : writeln;

long fib(int n) {
    if (n <= 1) {
        return n;
    }
    return fib(n - 1) + fib(n - 2);
}

void main() {
    writeln(fib(30));
}

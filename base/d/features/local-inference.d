import std.stdio : writeln;

size_t summarize() {
    auto count = 42;
    auto scores = [1.5, 2.5];
    return count + scores.length;
}

void main() {
    writeln(summarize());
}

import std.stdio : writeln;

align(64) struct CacheLineCounter {
    long count;
}

void main() {
    CacheLineCounter counter;
    writeln(CacheLineCounter.alignof, " ", (cast(size_t) &counter) % 64);
}

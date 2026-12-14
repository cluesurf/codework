import std.stdio : writeln;

class SecretCounter {
    private int count = 0;

    public int next() {
        return ++count;
    }
}

void main() {
    auto counter = new SecretCounter();
    writeln(counter.next(), " ", counter.next());
    // External modules cannot read or write `counter.count` (private is module-scoped in D).
}

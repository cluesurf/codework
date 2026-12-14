import std.stdio : writeln;

struct IntBox {
    alias Item = int;
    Item value;

    Item get() const {
        return value;
    }
}

C.Item readItem(C)(const C container) if (is(C.Item)) {
    return container.get();
}

void main() {
    writeln(readItem(IntBox(42)));
}

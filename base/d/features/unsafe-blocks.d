import std.stdio : writeln;

int readUnchecked(const(int)[] items, size_t index) @safe {
    assert(index < items.length);
    // return *(items.ptr + index); // compile error in @safe: pointer arithmetic is forbidden
    return (() @trusted => *(items.ptr + index))();
}

void main() {
    writeln(readUnchecked([10, 20, 30], 2));
}

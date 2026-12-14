import std.stdio : writeln;

T firstOrDefault(T)(const(T)[] items, T fallback) {
    return items.length > 0 ? items[0] : fallback;
}

void main() {
    writeln(firstOrDefault([10, 20], 0));
    writeln(firstOrDefault!string([], "none"));
}

import std.stdio : writeln;
import std.traits : isSomeString;

auto stringifyValue(T)(T value) {
    static if (isSomeString!T) {
        return value.length;
    } else {
        return value + 1;
    }
}

void main() {
    writeln(stringifyValue("hello"), " ", stringifyValue(10));
}

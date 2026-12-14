import std.meta : staticMap;
import std.stdio : writeln;
import std.typecons : Tuple;

struct Box(T) {
    T value;
}

Tuple!(staticMap!(Box, Ts)) wrapEach(Ts...)(Ts values) {
    Tuple!(staticMap!(Box, Ts)) result;
    static foreach (index, T; Ts) {
        result[index] = Box!T(values[index]);
    }
    return result;
}

void main() {
    auto wrapped = wrapEach(1, "two", true);
    auto single = wrapEach("only");
    writeln(wrapped[0].value, " ", wrapped[1].value, " ", wrapped[2].value);
    writeln(single[0].value);
}

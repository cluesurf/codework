import std.stdio : writeln;
import std.typecons : tuple;

void main() {
    auto pair = tuple("Ada", 1843);
    writeln(pair[0], " ", pair[1]);
}

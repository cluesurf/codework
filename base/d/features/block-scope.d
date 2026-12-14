import std.stdio : writeln;
import std.typecons : Tuple, tuple;

int total = 10;

Tuple!(int, int) blockScopeDemo() {
    int innerTotal;
    {
        int total = 25;
        innerTotal = total;
    }
    return tuple(innerTotal, total);
}

void main() {
    auto pair = blockScopeDemo();
    writeln(pair[0], " ", pair[1]);
}

import std.conv : text;
import std.stdio : writeln;

// D supports user-defined implicit conversions via `alias this`.
struct Meters {
    int value;
    alias value this;
}

string walkDistance(int distance) {
    return text(distance, "m");
}

void main() {
    writeln(walkDistance(5));
    writeln(walkDistance(Meters(12)));
}

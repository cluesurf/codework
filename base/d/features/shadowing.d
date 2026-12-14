import std.conv : to;
import std.stdio : writeln;

immutable string value = "42";

struct Doubler {
    int value;

    int compute() const {
        // Shadows struct field `this.value` inside this method scope.
        int value = this.value * 2;
        return value;
    }
}

void main() {
    // Shadows module-level string `value` with a local integer binding.
    int value = to!int(.value);
    writeln(Doubler(value).compute());
}

// Run with compiler line coverage instrumentation (emits .lst report):
// dmd -cov -unittest -run coverage-instrumentation.d
import std.stdio : writeln;

string classify(int n) {
    if (n >= 0) {
        return "non-negative";
    } else {
        return "negative";
    }
}

unittest {
    assert(classify(5) == "non-negative");
}

void main() {
    writeln(classify(5));
}

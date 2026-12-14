import std.math : isNaN;
import std.stdio : writeln;

struct Metrics {
    int count;
    double ratio;
    bool active;
    string label;
}

void main() {
    // D deterministically initializes every field to `.init` (0, NaN for floats, false, "").
    Metrics metrics;
    writeln(metrics.count, " ", isNaN(metrics.ratio), " ", metrics.active, " ", metrics.label.length);
}

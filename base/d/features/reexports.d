module prelude;

// Publicly reexport `clamp` through this facade module.
public import std.algorithm.comparison : clamp;

import std.stdio : writeln;

void main() {
    writeln(clamp(15, 0, 10), " ", clamp(-2, 0, 10));
}

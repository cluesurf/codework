import std.stdio : writeln;

int probeCount = 0;

bool probeSideEffect() {
    probeCount++;
    return true;
}

bool safeDivides(int divisor, int dividend) {
    return divisor != 0 && (dividend % divisor == 0);
}

void main() {
    bool divides = safeDivides(0, 10);
    bool skipped = true || probeSideEffect();
    writeln(divides, " ", skipped, " ", probeCount);
}

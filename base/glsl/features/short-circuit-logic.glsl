#version 460 core

int probeCount = 0;

bool safeDivides(int divisor, int dividend) {
    return divisor != 0 && (dividend % divisor == 0);
}

bool probeSideEffect() {
    probeCount += 1;
    return true;
}

void main() {
    bool a = safeDivides(0, 10);        // false; skips modulo by zero
    bool b = true || probeSideEffect(); // true; probeCount stays 0
}

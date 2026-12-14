int probeCount = 0;

bool safeDivides(int divisor, int dividend) {
    return divisor != 0 && (dividend % divisor == 0);
}

bool probeSideEffect() {
    probeCount++;
    return true;
}

void main() {
    bool divides = safeDivides(0, 10);
    bool shortCircuited = true || probeSideEffect();
    print(divides + " " + shortCircuited + " probes=" + probeCount + "\n");
}

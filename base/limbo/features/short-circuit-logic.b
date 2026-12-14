probeCount := 0;

probeSideEffect(): int {
    probeCount++;
    return 1;
}

safeDivides(divisor, dividend: int): int {
    return divisor != 0 && (dividend % divisor == 0);
}

check(): (int, int, int) {
    a := safeDivides(0, 10);
    b := 1 || probeSideEffect();
    return (a, b, probeCount); # (0, 1, 0)
}

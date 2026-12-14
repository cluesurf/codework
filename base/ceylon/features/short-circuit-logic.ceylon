variable Integer probeCount = 0;

Boolean probeSideEffect() {
    probeCount += 1;
    return true;
}

Boolean safeDivides(Integer divisor, Integer dividend)
        => divisor != 0 && dividend % divisor == 0;

shared void run() {
    Boolean divisible = safeDivides(0, 10);
    Boolean shortCircuited = true || probeSideEffect();
    print("divisible=``divisible`` shortCircuited=``shortCircuited`` probes=``probeCount``");
}

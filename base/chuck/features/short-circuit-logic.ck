0 => int probeCount;

fun int probeSideEffect() {
    probeCount++;
    return true;
}

fun int safeDivides(int divisor, int dividend) {
    return divisor != 0 && (dividend % divisor == 0);
}

<<< safeDivides(0, 10) >>>;
<<< (true || probeSideEffect()), probeCount >>>; // 1 0

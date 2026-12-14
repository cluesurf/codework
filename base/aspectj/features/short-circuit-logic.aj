public class ShortCircuitLogic {
    static int probeCount = 0;

    static boolean safeDivides(int divisor, int dividend) {
        return divisor != 0 && (dividend % divisor == 0);
    }

    static boolean probeSideEffect() {
        probeCount++;
        return true;
    }

    public static boolean run() {
        boolean safe = safeDivides(0, 10);
        boolean skipped = true || probeSideEffect();
        return !safe && skipped && probeCount == 0;
    }
}

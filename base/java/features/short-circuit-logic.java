public class ShortCircuitLogic {
    static int probeCount = 0;

    static boolean safeDivides(int divisor, int dividend) {
        return divisor != 0 && (dividend % divisor == 0);
    }

    static boolean probeSideEffect() {
        probeCount++;
        return true;
    }

    public static void main(String[] args) {
        boolean divides = safeDivides(0, 10);
        boolean skipped = true || probeSideEffect();
        System.out.println(divides + " " + skipped + " probeCount=" + probeCount);
    }
}

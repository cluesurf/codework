class ShortCircuitLogic {
    /*@ spec_public @*/ static int probeCount = 0;

    //@ ensures \result <==> (divisor != 0 && dividend % divisor == 0);
    //@ pure
    static boolean safeDivides(int divisor, int dividend) {
        return divisor != 0 && (dividend % divisor == 0);
    }

    //@ assignable probeCount;
    static boolean probeSideEffect() {
        probeCount++;
        return true;
    }

    public static void main(String[] args) {
        boolean dividesZero = safeDivides(0, 10);
        boolean skipped = true || probeSideEffect();
        //@ assert !dividesZero && skipped && probeCount == 0;
        System.out.println(dividesZero + " " + skipped + " probeCount=" + probeCount);
    }
}

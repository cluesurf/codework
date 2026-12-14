public class ShortCircuitDemo {
    public Integer probeCount = 0;

    public Boolean safeDivides(Integer divisor, Integer dividend) {
        return divisor != 0 && Math.mod(dividend, divisor) == 0;
    }

    public Boolean probeSideEffect() {
        probeCount++;
        return true;
    }

    public List<Boolean> run() {
        return new List<Boolean>{ safeDivides(0, 10), true || probeSideEffect() };
    }
}

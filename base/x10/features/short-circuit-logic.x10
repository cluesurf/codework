public class ShortCircuitLogic {
    static var probeCount: Long = 0;

    public static def safeDivides(divisor: Long, dividend: Long): Boolean {
        return divisor != 0 && (dividend % divisor == 0);
    }

    public static def probeSideEffect(): Boolean {
        probeCount++;
        return true;
    }

    public static def main(args: Rail[String]) {
        val divides = safeDivides(0, 10);
        val shortCircuited = true || probeSideEffect();
        Console.OUT.println("divides=" + divides + " or=" + shortCircuited + " probes=" + probeCount);
    }
}

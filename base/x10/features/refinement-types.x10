public class RefinementTypes {
    public static type NonZero = Long{self != 0};

    public static def divide(numerator: Long, denominator: NonZero): Long {
        return numerator / denominator;
    }

    public static def main(args: Rail[String]) {
        val divisor: NonZero = 4;
        Console.OUT.println(divide(20, divisor));
        // divide(20, 0); // compile-time constraint error: 0 violates self != 0
    }
}

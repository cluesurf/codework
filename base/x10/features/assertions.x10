public class Assertions {
    public static def positiveRatio(numerator: Long, denominator: Long): Long {
        assert denominator > 0 : "denominator must be positive";
        return numerator / denominator;
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(positiveRatio(10, 2));
        try {
            positiveRatio(10, 0);
        } catch (err: AssertionError) {
            Console.OUT.println("assertion failed: " + err.getMessage());
        }
    }
}

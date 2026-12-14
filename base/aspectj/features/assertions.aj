public class Assertions {
    public static double positiveRatio(double numerator, double denominator) {
        assert denominator > 0 : "denominator must be positive";
        return numerator / denominator;
    }
}

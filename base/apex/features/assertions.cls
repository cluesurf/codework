public class RatioGuard {
    public static Decimal positiveRatio(Decimal numerator, Decimal denominator) {
        Assert.isTrue(denominator > 0, 'denominator must be positive');
        return numerator / denominator;
    }
}

public class DecimalDemo {
    public static Boolean checkExactDecimals() {
        Decimal sum = 0.1 + 0.2;
        Decimal total = 19.99 * 3;
        return (sum == 0.3) && (total == 59.97);
    }
}

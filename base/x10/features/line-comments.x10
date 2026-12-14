public class LineComments {
    // Doubles the supplied integer and returns the product.
    public static def doubleValue(n: Long): Long {
        return 2 * n; // Multiply by 2 to double the input
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(doubleValue(6));
        Console.OUT.println(doubleValue(-3));
    }
}

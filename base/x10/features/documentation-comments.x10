public class DocumentationComments {
    /**
     * Multiplies an integer by two.
     *
     * @param n input integer to double
     * @return twice the value of n
     */
    public static def doubleValue(n: Long): Long {
        return n * 2;
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(doubleValue(6));
    }
}

public class StaticTyping {
    public static def lineTotal(unitPrice: Long, quantity: Long): Long {
        return unitPrice * quantity;
    }

    public static def main(args: Rail[String]) {
        val total: Long = lineTotal(15, 3);
        Console.OUT.println(total);
        // lineTotal("15", 3); // compile-time type error: String is not Long
    }
}

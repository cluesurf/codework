public class HigherOrderFunctions {
    public static def applyTwice(fn: (Long) => Long, value: Long): Long {
        return fn(fn(value));
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(applyTwice((x: Long) => x + 3, 4));
        Console.OUT.println(applyTwice((x: Long) => x * 2, 3));
    }
}

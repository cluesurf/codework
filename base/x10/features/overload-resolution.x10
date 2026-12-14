public class OverloadResolution {
    public static def describe(value: Long): String {
        return "int: " + value;
    }

    public static def describe(value: String): String {
        return "text: " + value;
    }

    public static def describe(first: Long, second: Long): String {
        return "pair: " + (first + second);
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(describe(42));
        Console.OUT.println(describe("hi"));
        Console.OUT.println(describe(3, 4));
    }
}

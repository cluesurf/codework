public class BoundedParameters {
    static class Token {}

    public static def largest[T](first: T, second: T){T <: Comparable[T]}: T {
        return first.compareTo(second) >= 0n ? first : second;
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(largest(7, 12));
        Console.OUT.println(largest("apple", "pear"));
        // largest(new Token(), new Token()); // compile error: Token does not satisfy Comparable[Token]
    }
}

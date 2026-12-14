public class StringLiterals {
    public static def main(args: Rail[String]) {
        val greeting = "Hello, \"world\"\n";

        assert greeting.length() == 15n;
        Console.OUT.print(greeting);
        Console.OUT.println("length=" + greeting.length());
    }
}

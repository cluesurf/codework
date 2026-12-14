public class StringLiterals {
    public static boolean checkGreeting() {
        String greeting = "Hello, \"world\"\n";
        return greeting.contains("\"world\"") && greeting.endsWith("\n");
    }
}

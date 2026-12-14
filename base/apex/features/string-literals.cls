public class StringDemo {
    public static Boolean checkGreeting() {
        String greeting = 'Hello, "world"\n';
        return greeting.contains('"world"') && greeting.endsWith('\n');
    }
}

public class Interfaces {
    static interface Greeter {
        def greet(name: String): String;
    }

    static class FriendlyGreeter implements Greeter {
        public def greet(name: String): String {
            return "Hello, " + name + "!";
        }
    }

    public static def main(args: Rail[String]) {
        val greeter: Greeter = new FriendlyGreeter();
        Console.OUT.println(greeter.greet("Ada"));
    }
}

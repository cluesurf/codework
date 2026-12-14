public class Interfaces {
    interface Greeter {
        String greet(String name);
    }

    static class FriendlyGreeter implements Greeter {
        @Override
        public String greet(String name) {
            return "Hello, " + name + "!";
        }
    }

    public static String run() {
        Greeter greeter = new FriendlyGreeter();
        return greeter.greet("Ada"); // "Hello, Ada!"
    }
}

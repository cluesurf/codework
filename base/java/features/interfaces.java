public class Interfaces {
    interface Greeter {
        String greet(String name);
    }

    static class FriendlyGreeter implements Greeter {
        public String greet(String name) {
            return "Hello, " + name + "!";
        }
    }

    public static void main(String[] args) {
        Greeter greeter = new FriendlyGreeter();
        System.out.println(greeter.greet("Ada"));
    }
}

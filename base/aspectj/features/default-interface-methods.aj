public class DefaultInterfaceMethods {
    interface Greeter {
        String name();
        default String welcome() {
            return "Hello, " + name();
        }
    }

    static class PlainGreeter implements Greeter {
        public String name() { return "Mia"; }
    }

    static class FormalGreeter implements Greeter {
        public String name() { return "Mia"; }
        @Override
        public String welcome() { return "Greetings, Dr. " + name(); }
    }
}

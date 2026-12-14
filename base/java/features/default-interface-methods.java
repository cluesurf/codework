public class DefaultInterfaceMethods {
    interface Greeter {
        String name();
        default String welcome() { return "Hello, " + name(); }
    }

    record PlainGreeter(String name) implements Greeter {}

    record FormalGreeter(String name) implements Greeter {
        public String welcome() { return "Greetings, Dr. " + name(); }
    }

    public static void main(String[] args) {
        System.out.println(new PlainGreeter("Mia").welcome());
        System.out.println(new FormalGreeter("Mia").welcome());
    }
}

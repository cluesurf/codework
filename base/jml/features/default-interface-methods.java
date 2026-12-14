class DefaultInterfaceMethods {
    interface Greeter {
        //@ ensures \result != null;
        //@ pure
        String name();

        //@ ensures \result != null;
        //@ pure
        default String welcome() {
            return "Hello, " + name();
        }
    }

    static final class PlainGreeter implements Greeter {
        final String person;
        PlainGreeter(String person) { this.person = person; }
        @Override public String name() { return person; }
    }

    static final class FormalGreeter implements Greeter {
        final String person;
        FormalGreeter(String person) { this.person = person; }
        @Override public String name() { return person; }
        @Override public String welcome() { return "Greetings, Dr. " + name(); }
    }

    public static void main(String[] args) {
        System.out.println(new PlainGreeter("Mia").welcome());
        System.out.println(new FormalGreeter("Mia").welcome());
    }
}

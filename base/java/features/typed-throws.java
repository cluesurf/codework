public class TypedThrows {
    sealed abstract static class PortError extends Exception permits Empty, OutOfRange {}
    static final class Empty extends PortError {}
    static final class OutOfRange extends PortError {}

    static int parsePort(String text) throws PortError {
        if (text.isEmpty()) throw new Empty();
        int port = Integer.parseInt(text);
        if (port < 1 || port > 65535) throw new OutOfRange();
        return port;
    }

    static String describePort(String text) {
        try {
            return String.valueOf(parsePort(text));
        } catch (PortError error) {
            return switch (error) {
                case Empty _ -> "empty";
                case OutOfRange _ -> "out of range";
            };
        }
    }

    public static void main(String[] args) {
        System.out.println(describePort("8080"));
        System.out.println(describePort(""));
        System.out.println(describePort("70000"));
    }
}

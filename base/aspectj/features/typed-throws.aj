public class TypedThrows {
    static class PortError extends Exception {
        enum Kind { EMPTY, OUT_OF_RANGE }
        final Kind kind;
        PortError(Kind kind) { this.kind = kind; }
    }

    static int parsePort(String text) throws PortError {
        if (text.isEmpty()) throw new PortError(PortError.Kind.EMPTY);
        int port = Integer.parseInt(text);
        if (port < 1 || port > 65535) throw new PortError(PortError.Kind.OUT_OF_RANGE);
        return port;
    }

    public static String describePort(String text) {
        try {
            return "port=" + parsePort(text);
        } catch (PortError error) {
            return switch (error.kind) {
                case EMPTY -> "empty";
                case OUT_OF_RANGE -> "out-of-range";
            };
        }
    }
}

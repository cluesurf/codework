public class CheckedExceptions {
    static class InvalidPortException extends Exception {
        InvalidPortException(String message) { super(message); }
    }

    static int readPort(String text) throws InvalidPortException {
        int port = Integer.parseInt(text);
        if (port < 1 || port > 65535) {
            throw new InvalidPortException("Out of range: " + port);
        }
        return port;
    }

    public static int loadPort(String text) {
        try {
            return readPort(text);
        } catch (InvalidPortException error) {
            return 8080;
        }
    }
}

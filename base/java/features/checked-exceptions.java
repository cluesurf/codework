public class CheckedExceptions {
    static class PortFormatException extends Exception {
        PortFormatException(String message) { super(message); }
    }

    static int readPort(String text) throws PortFormatException {
        try {
            return Integer.parseInt(text);
        } catch (NumberFormatException error) {
            throw new PortFormatException("invalid port: " + text);
        }
    }

    public static void main(String[] args) {
        for (String input : new String[] {"8080", "bad"}) {
            try {
                System.out.println(readPort(input));
            } catch (PortFormatException error) {
                System.out.println(error.getMessage());
            }
        }
    }
}

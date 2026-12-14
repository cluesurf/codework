class CheckedExceptions {
    static class PortFormatException extends Exception {
        PortFormatException(String message) { super(message); }
    }

    /*@ public behavior
      @   requires text != null;
      @   ensures \result > 0;
      @   signals_only PortFormatException;
      @*/
    static int readPort(String text) throws PortFormatException {
        try {
            int port = Integer.parseInt(text);
            if (port <= 0) { throw new PortFormatException("non-positive port"); }
            return port;
        } catch (NumberFormatException error) {
            throw new PortFormatException("invalid port: " + text);
        }
    }

    public static void main(String[] args) {
        try {
            System.out.println(readPort("8080"));
            System.out.println(readPort("bad"));
        } catch (PortFormatException error) {
            System.out.println("caught: " + error.getMessage());
        }
    }
}

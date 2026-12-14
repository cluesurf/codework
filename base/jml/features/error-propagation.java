class ErrorPropagation {
    static class PortError extends Exception {
        PortError(String message) { super(message); }
    }

    /*@ public behavior
      @   requires raw != null;
      @   signals_only PortError;
      @*/
    static int parsePort(String raw) throws PortError {
        try {
            return Integer.parseInt(raw);
        } catch (NumberFormatException error) {
            throw new PortError("invalid port");
        }
    }

    /*@ public behavior
      @   ensures port >= 1024 ==> \result == port;
      @   signals (PortError) port < 1024;
      @*/
    static int checkPrivileged(int port) throws PortError {
        if (port < 1024) { throw new PortError("privileged port"); }
        return port;
    }

    static int openPort(String raw) throws PortError {
        return checkPrivileged(parsePort(raw));
    }

    public static void main(String[] args) {
        try { System.out.println(openPort("8080")); } catch (PortError e) { System.out.println(e.getMessage()); }
        try { System.out.println(openPort("80")); } catch (PortError e) { System.out.println(e.getMessage()); }
    }
}

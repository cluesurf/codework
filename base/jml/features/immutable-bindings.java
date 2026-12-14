class ImmutableBindings {
    public static void main(String[] args) {
        final int port = 8080;
        final int nextPort = port + 1;
        // port = 9090; // compile error: cannot assign a value to final variable port
        //@ assert port == 8080 && nextPort == 8081;
        System.out.println(port + " -> " + nextPort);
    }
}

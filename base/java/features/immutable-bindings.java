public class ImmutableBindings {
    public static void main(String[] args) {
        final int port = 8080;
        int nextPort = port + 1;
        // port = 9090; // compile error: cannot assign a value to final variable port
        System.out.println(nextPort);
    }
}

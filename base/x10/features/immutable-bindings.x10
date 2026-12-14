public class ImmutableBindings {
    public static def main(args: Rail[String]) {
        val port = 8080;
        val nextPort = port + 1;

        // port = 9090; // compile-time error: cannot assign to immutable val
        Console.OUT.println("port=" + port + " nextPort=" + nextPort);
    }
}

public class GreeterLsp {
    // Apex Language Server (apex-jorje-lsp) provides hover types and go-to-definition
    public static String greet(String name) {
        return 'Hello, ' + name + '!';
    }

    public static String sample() {
        return greet('Ada');
    }
}

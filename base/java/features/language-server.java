// Eclipse JDT Language Server (jdtls) hover on greet: String greet(String name)
public class LanguageServer {
    static String greet(String name) {
        return "Hello, " + name + "!";
    }

    public static void main(String[] args) {
        System.out.println(greet("Ada"));
    }
}

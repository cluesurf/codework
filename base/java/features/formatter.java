// Format in place with google-java-format: google-java-format --replace Formatter.java
public class Formatter {
    static String greet(String name) {
        return "Hello, " + name + "!";
    }

    public static void main(String[] args) {
        System.out.println(greet("Ada"));
    }
}

import java.util.ArrayList;

// Java, Kotlin, Scala, and Clojure share the JVM heap and call bytecode classes directly.
public class SharedPolyglotVmHosting {
    public static void main(String[] args) {
        ArrayList<String> list = new ArrayList<>();
        list.add("alpha");
        list.add("beta");
        System.out.println(list.size());
    }
}

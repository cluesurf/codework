import static java.lang.Math.max;
import static java.lang.Math.min;

public class SelectiveImports {
    public static void main(String[] args) {
        System.out.println(min(3, 7));
        System.out.println(max(3, 7));
        // abs(-3); // compile error: abs was not imported
    }
}

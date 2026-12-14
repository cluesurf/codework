import java.util.function.IntUnaryOperator;

public class HigherOrderFunctions {
    static int applyTwice(IntUnaryOperator fn, int value) {
        return fn.applyAsInt(fn.applyAsInt(value));
    }

    public static void main(String[] args) {
        int result = applyTwice(x -> x + 3, 4);
        System.out.println(result);
    }
}

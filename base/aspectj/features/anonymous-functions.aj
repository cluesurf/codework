import java.util.function.IntUnaryOperator;

public class AnonymousFunctions {
    static IntUnaryOperator makeAdder(int step) {
        return value -> value + step;
    }

    public static int run() {
        IntUnaryOperator addFive = makeAdder(5);
        return addFive.applyAsInt(7); // 12
    }
}

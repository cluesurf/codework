import java.util.function.IntUnaryOperator;

public class AnonymousFunctions {
    static IntUnaryOperator makeAdder(int step) {
        return value -> value + step;
    }

    public static void main(String[] args) {
        IntUnaryOperator addFive = makeAdder(5);
        System.out.println(addFive.applyAsInt(7));
    }
}

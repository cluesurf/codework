import java.util.List;
import java.util.function.IntUnaryOperator;

public class FirstClassFunctions {
    static int addOne(int x) { return x + 1; }
    static int square(int x) { return x * x; }

    static int applyAll(List<IntUnaryOperator> operations, int input) {
        int current = input;
        for (IntUnaryOperator operation : operations) {
            current = operation.applyAsInt(current);
        }
        return current;
    }

    public static void main(String[] args) {
        List<IntUnaryOperator> operations = List.of(
            FirstClassFunctions::addOne,
            FirstClassFunctions::square
        );
        System.out.println(applyAll(operations, 3));
    }
}

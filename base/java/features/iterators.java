import java.util.stream.IntStream;

public class Iterators {
    static int oddSquareSum(int[] values) {
        return IntStream.of(values)
                .filter(n -> n % 2 != 0)
                .map(n -> n * n)
                .sum();
    }

    public static void main(String[] args) {
        System.out.println(oddSquareSum(new int[] {1, 2, 3, 4, 5}));
    }
}

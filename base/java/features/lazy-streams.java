import java.util.List;
import java.util.stream.IntStream;

public class LazyStreams {
    static List<Integer> firstEvenNaturals(int limit) {
        return IntStream.iterate(1, n -> n + 1)
            .filter(n -> n % 2 == 0)
            .limit(limit)
            .boxed()
            .toList();
    }

    public static void main(String[] args) {
        System.out.println(firstEvenNaturals(4));
    }
}

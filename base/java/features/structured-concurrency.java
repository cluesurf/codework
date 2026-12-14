import java.util.concurrent.Executors;
import java.util.concurrent.Future;

public class StructuredConcurrency {
    static int scopedSum() throws Exception {
        try (var scope = Executors.newVirtualThreadPerTaskExecutor()) {
            Future<Integer> left = scope.submit(() -> 2 * 21);
            Future<Integer> right = scope.submit(() -> 1 + 1);
            return left.get() + right.get();
        }
    }

    public static void main(String[] args) throws Exception {
        System.out.println(scopedSum());
    }
}

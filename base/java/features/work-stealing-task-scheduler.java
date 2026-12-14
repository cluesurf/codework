import java.util.concurrent.ForkJoinPool;
import java.util.stream.IntStream;

public class WorkStealingTaskScheduler {
    static long sumSquaresParallel(int limit) {
        return ForkJoinPool.commonPool()
                .submit(() -> IntStream.rangeClosed(1, limit).parallel().mapToLong(i -> (long) i * i).sum())
                .join();
    }

    public static void main(String[] args) {
        System.out.println(sumSquaresParallel(16) + " " + sumSquaresParallel(4));
    }
}

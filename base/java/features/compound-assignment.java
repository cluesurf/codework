import java.util.Arrays;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.function.IntSupplier;

public class CompoundAssignment {
    static void bumpSlot(int[] counts, IntSupplier getIndex) {
        counts[getIndex.getAsInt()] += 5;
    }

    public static void main(String[] args) {
        int[] counts = {10, 20};
        AtomicInteger callCounter = new AtomicInteger();
        bumpSlot(counts, () -> {
            callCounter.incrementAndGet();
            return 1;
        });
        System.out.println(Arrays.toString(counts) + " calls=" + callCounter.get());
    }
}

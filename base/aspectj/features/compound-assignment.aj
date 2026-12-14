import java.util.function.IntSupplier;

public class CompoundAssignment {
    static int callCounter = 0;

    static void bumpSlot(int[] counts, IntSupplier getIndex) {
        counts[getIndex.getAsInt()] += 5;
    }

    public static int[] run() {
        int[] counts = { 1, 2, 3 };
        bumpSlot(counts, () -> {
            callCounter++;
            return 1;
        });
        return new int[] { counts[1], callCounter }; // { 7, 1 }
    }
}

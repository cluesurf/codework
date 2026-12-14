import java.lang.foreign.Arena;
import java.lang.foreign.MemorySegment;
import java.lang.foreign.ValueLayout;

public class MemorySafety {
    static int sumSlice(MemorySegment view, long count) {
        int total = 0;
        for (long i = 0; i < count; i++) total += view.getAtIndex(ValueLayout.JAVA_INT, i);
        return total;
    }

    public static void main(String[] args) {
        try (Arena arena = Arena.ofConfined()) {
            MemorySegment buf = arena.allocate(ValueLayout.JAVA_INT, 4);
            buf.setAtIndex(ValueLayout.JAVA_INT, 0, 2);
            buf.setAtIndex(ValueLayout.JAVA_INT, 1, 4);
            buf.setAtIndex(ValueLayout.JAVA_INT, 2, 6);
            int total = sumSlice(buf.asReadOnly(), 3);
            buf.setAtIndex(ValueLayout.JAVA_INT, 3, 8);
            System.out.println("sum=" + total + " len=4");
        }
    }
}

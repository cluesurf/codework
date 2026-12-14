import static stats.MathStats.min;
import static stats.MathStats.max;

public class SelectiveImports {
    public static int[] bounds() {
        int low = min(3, 7);
        int high = max(3, 7);
        // Calling unqualified abs(-3) fails because abs was not imported.
        return new int[] { low, high };
    }
}

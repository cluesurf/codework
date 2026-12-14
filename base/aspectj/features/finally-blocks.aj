import java.util.List;

public class FinallyBlocks {
    public static void runWithCleanup(boolean shouldFail, List<String> log) {
        try {
            log.add("open");
            if (shouldFail) {
                throw new IllegalStateException("boom");
            }
        } finally {
            log.add("closed");
        }
    }
}

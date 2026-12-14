import java.util.ArrayList;
import java.util.List;

public class FinallyBlocks {
    static void runWithCleanup(boolean shouldFail, List<String> log) {
        log.add("open");
        try {
            if (shouldFail) throw new IllegalStateException("failed");
        } finally {
            log.add("closed");
        }
    }

    public static void main(String[] args) {
        List<String> okLog = new ArrayList<>();
        runWithCleanup(false, okLog);
        List<String> failLog = new ArrayList<>();
        try {
            runWithCleanup(true, failLog);
        } catch (IllegalStateException ignored) {}
        System.out.println(okLog + " " + failLog);
    }
}

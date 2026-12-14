import java.util.ArrayList;
import java.util.List;

class FinallyBlocks {
    /*@ public behavior
      @   requires log != null;
      @   ensures log.get(log.size() - 1).equals("closed");
      @   signals (IllegalStateException) log.get(log.size() - 1).equals("closed");
      @*/
    static void runWithCleanup(boolean shouldFail, List<String> log) {
        log.add("open");
        try {
            if (shouldFail) { throw new IllegalStateException("boom"); }
        } finally {
            log.add("closed");
        }
    }

    public static void main(String[] args) {
        List<String> okLog = new ArrayList<>();
        runWithCleanup(false, okLog);
        List<String> failLog = new ArrayList<>();
        try { runWithCleanup(true, failLog); } catch (IllegalStateException ignored) { }
        System.out.println(okLog + " | " + failLog);
    }
}

import x10.util.ArrayList;

public class FinallyBlocks {
    public static def runWithCleanup(shouldFail: Boolean, log: ArrayList[String]) {
        try {
            log.add("open");
            if (shouldFail) {
                throw new Exception("failed");
            }
        } finally {
            log.add("closed");
        }
    }

    public static def main(args: Rail[String]) {
        val okLog = new ArrayList[String]();
        runWithCleanup(false, okLog);
        Console.OUT.println(okLog);

        val failLog = new ArrayList[String]();
        try {
            runWithCleanup(true, failLog);
        } catch (err: Exception) {
            Console.OUT.println(failLog);
        }
    }
}

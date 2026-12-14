public class CleanupRunner {
    public class SimulatedException extends Exception {}

    public static void runWithCleanup(Boolean shouldFail, List<String> log) {
        try {
            log.add('open');
            if (shouldFail) {
                throw new SimulatedException('boom');
            }
        } finally {
            log.add('closed');
        }
    }
}

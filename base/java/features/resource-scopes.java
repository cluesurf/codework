import java.util.ArrayList;
import java.util.List;

public class ResourceScopes {
    static class MockLock implements AutoCloseable {
        final List<String> log;
        MockLock(List<String> log) { this.log = log; log.add("acquired"); }
        public void close() { log.add("released"); }
    }

    public static void main(String[] args) {
        List<String> okLog = new ArrayList<>();
        try (MockLock lock = new MockLock(okLog)) { okLog.add("work"); }
        List<String> failLog = new ArrayList<>();
        try (MockLock lock = new MockLock(failLog)) {
            throw new IllegalStateException("abort");
        } catch (IllegalStateException ignored) {}
        System.out.println(okLog + " " + failLog);
    }
}

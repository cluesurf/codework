// Run with generational ZGC: java -XX:+UseZGC ConcurrentLowPauseGc.java
import java.util.concurrent.atomic.AtomicInteger;

public class ConcurrentLowPauseGc {
    record Session(int id, byte[] payload) {}

    public static void main(String[] args) throws InterruptedException {
        AtomicInteger ticks = new AtomicInteger();
        Thread worker = new Thread(() -> {
            for (int i = 0; i < 10_000; i++) ticks.incrementAndGet();
        });
        worker.start();
        int checksum = 0;
        for (int i = 0; i < 100_000; i++) {
            Session session = new Session(i, new byte[64]);
            checksum ^= session.id();
        }
        worker.join();
        System.out.println("ticks=" + ticks.get() + " checksum=" + checksum);
    }
}

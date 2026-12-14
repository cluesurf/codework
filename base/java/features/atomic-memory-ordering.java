import java.util.concurrent.atomic.AtomicBoolean;

public class AtomicMemoryOrdering {
    static int payload = 0;
    static final AtomicBoolean ready = new AtomicBoolean(false);

    public static void main(String[] args) throws InterruptedException {
        int[] observed = new int[1];
        Thread consumer = new Thread(() -> {
            while (!ready.getAcquire()) {
                Thread.onSpinWait();
            }
            observed[0] = payload;
        });
        Thread producer = new Thread(() -> {
            payload = 42;
            ready.setRelease(true);
        });
        consumer.start();
        producer.start();
        producer.join();
        consumer.join();
        System.out.println(observed[0]);
    }
}

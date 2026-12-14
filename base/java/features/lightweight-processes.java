import java.util.concurrent.BlockingQueue;
import java.util.concurrent.LinkedBlockingQueue;

public class LightweightProcesses {
    static int sumSpawnedProducts() throws InterruptedException {
        BlockingQueue<Integer> inbox = new LinkedBlockingQueue<>();
        Thread.startVirtualThread(() -> inbox.add(6 * 7));
        Thread.startVirtualThread(() -> inbox.add(3 * 5));
        return inbox.take() + inbox.take();
    }

    public static void main(String[] args) throws InterruptedException {
        System.out.println(sumSpawnedProducts());
    }
}

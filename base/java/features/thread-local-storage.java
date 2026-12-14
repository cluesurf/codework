public class ThreadLocalStorage {
    static final ThreadLocal<Integer> counter = ThreadLocal.withInitial(() -> 0);

    public static void main(String[] args) throws InterruptedException {
        int[] results = new int[2];
        Thread a = new Thread(() -> {
            for (int i = 0; i < 3; i++) counter.set(counter.get() + 1);
            results[0] = counter.get();
        });
        Thread b = new Thread(() -> {
            for (int i = 0; i < 7; i++) counter.set(counter.get() + 1);
            results[1] = counter.get();
        });
        a.start();
        b.start();
        a.join();
        b.join();
        System.out.println(results[0] + " " + results[1] + " " + counter.get());
    }
}

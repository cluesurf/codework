public class ThreadSums {
    static int sum(int[] values) {
        int total = 0;
        for (int v : values) total += v;
        return total;
    }

    public static int run() throws InterruptedException {
        int[] partials = new int[2];
        Thread first = new Thread(() -> partials[0] = sum(new int[] { 1, 2, 3 }));
        Thread second = new Thread(() -> partials[1] = sum(new int[] { 4, 5, 6 }));
        first.start();
        second.start();
        first.join();
        second.join();
        return partials[0] + partials[1]; // 21
    }
}

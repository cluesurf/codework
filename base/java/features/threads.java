public class Threads {
    public static void main(String[] args) throws InterruptedException {
        int[] partial = new int[2];
        Thread left = new Thread(() -> {
            for (int n : new int[] {1, 2, 3}) partial[0] += n;
        });
        Thread right = new Thread(() -> {
            for (int n : new int[] {4, 5, 6}) partial[1] += n;
        });
        left.start();
        right.start();
        left.join();
        right.join();
        System.out.println(partial[0] + partial[1]);
    }
}

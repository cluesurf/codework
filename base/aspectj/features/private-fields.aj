public class SecretCounter {
    private int count = 0;

    public int next() {
        count += 1;
        return count;
    }

    public static int[] run() {
        SecretCounter counter = new SecretCounter();
        return new int[] { counter.next(), counter.next() }; // { 1, 2 }
    }
}

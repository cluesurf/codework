public class JitHotLoop {
    static long sumStep(int n) {
        long total = 0;
        for (int i = 1; i <= n; i++) {
            total += i;
        }
        return total;
    }

    public static void main(String[] args) {
        long result = 0;
        for (int run = 0; run < 200; run++) {
            result = sumStep(100_000);
        }
        System.out.println(result); // 5000050000
    }
}

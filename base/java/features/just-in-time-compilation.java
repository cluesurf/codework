// Observe HotSpot tiered JIT compilation:
// java -XX:+PrintCompilation JustInTimeCompilation.java
public class JustInTimeCompilation {
    static long sumStep(int n) {
        long sum = 0;
        for (int i = 1; i <= n; i++) sum += i;
        return sum;
    }

    public static void main(String[] args) {
        long result = 0;
        for (int round = 0; round < 200; round++) {
            result = sumStep(100_000);
        }
        System.out.println(result);
    }
}

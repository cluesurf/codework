public class PosttestLoops {
    static int countDigits(int n) {
        int remaining = Math.abs(n);
        int digits = 0;
        do {
            digits++;
            remaining /= 10;
        } while (remaining > 0);
        return digits;
    }

    public static void main(String[] args) {
        System.out.println(countDigits(0));
        System.out.println(countDigits(4096));
    }
}

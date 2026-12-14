public class PosttestLoops {
    public static int countDigits(int n) {
        int digits = 0;
        do {
            n /= 10;
            digits++;
        } while (n != 0);
        return digits; // countDigits(0) == 1
    }
}

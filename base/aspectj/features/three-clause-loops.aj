public class ThreeClauseLoops {
    public static int sumPowersOfTwo() {
        int total = 0;
        for (int x = 1; x < 100; x *= 2) {
            total += x;
        }
        return total; // 127
    }
}

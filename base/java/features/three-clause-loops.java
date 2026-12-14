public class ThreeClauseLoops {
    static int sumPowersBelow(int limit) {
        int sum = 0;
        for (int x = 1; x < limit; x *= 2) {
            sum += x;
        }
        return sum;
    }

    public static void main(String[] args) {
        System.out.println(sumPowersBelow(100) + " " + sumPowersBelow(10));
    }
}

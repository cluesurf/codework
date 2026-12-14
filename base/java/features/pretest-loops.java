public class PretestLoops {
    static int halvings(int n) {
        int steps = 0;
        while (n > 1) {
            n /= 2;
            steps++;
        }
        return steps;
    }

    public static void main(String[] args) {
        System.out.println(halvings(16) + " " + halvings(1));
    }
}

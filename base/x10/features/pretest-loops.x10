public class PretestLoops {
    public static def halvings(var n: Long): Long {
        var steps: Long = 0;
        while (n > 1) {
            n /= 2;
            steps++;
        }
        return steps;
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(halvings(16));
        Console.OUT.println(halvings(1));
    }
}

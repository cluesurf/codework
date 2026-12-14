public class ThreeClauseLoops {
    public static def sumPowersBelow(limit: Long): Long {
        var total: Long = 0;
        for (var x: Long = 1; x < limit; x *= 2) {
            total += x;
        }
        return total;
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(sumPowersBelow(100));
        Console.OUT.println(sumPowersBelow(10));
    }
}

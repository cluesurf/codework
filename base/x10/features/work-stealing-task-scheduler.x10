public class WorkStealingTaskScheduler {
    public static def sumSquaresParallel(count: Long): Long {
        val squares = new Rail[Long](count);
        finish for (i in 1..count) async {
            squares(i - 1) = i * i;
        }
        var total: Long = 0;
        for (value in squares) {
            total += value;
        }
        return total;
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(sumSquaresParallel(16));
        Console.OUT.println(sumSquaresParallel(4));
    }
}

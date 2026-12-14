public class Ranges {
    public static def sumEvenRange(start: Long, stop: Long, step: Long): Long {
        val bounds: LongRange = start..stop;
        var total: Long = 0;
        for (value in bounds) {
            if ((value - start) % step == 0) {
                total += value;
            }
        }
        return total;
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(sumEvenRange(2, 10, 2));
    }
}

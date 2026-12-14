public class PosttestLoops {
    public static def countDigits(var n: Long): Long {
        var digits: Long = 0;
        do {
            digits++;
            n /= 10;
        } while (n > 0);
        return digits;
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(countDigits(0));
        Console.OUT.println(countDigits(4096));
    }
}

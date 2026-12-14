public class BraceDelimitedBlocks {
    public static def clamp(value: Long, low: Long, high: Long): Long {
        if (value < low) {
            return low;
        } else if (value > high) {
            return high;
        } else {
            return value;
        }
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(clamp(15, 0, 10));
        Console.OUT.println(clamp(-3, 0, 10));
        Console.OUT.println(clamp(7, 0, 10));
    }
}

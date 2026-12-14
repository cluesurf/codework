public class ShiftOperators {
    public static def main(args: Rail[String]) {
        val left = 3n << 2n;
        val arithRight = -16n >> 2n;
        val unsignedRight = -16n >>> 2n;

        Console.OUT.println("left=" + left + " arith=" + arithRight + " logical=" + unsignedRight);
    }
}

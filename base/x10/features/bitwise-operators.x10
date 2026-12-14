public class BitwiseOperators {
    public static def main(args: Rail[String]) {
        val maskA = 0xC; // 0b1100 (12)
        val maskB = 0xA; // 0b1010 (10)

        val andBits = maskA & maskB;
        val orBits = maskA | maskB;
        val xorBits = maskA ^ maskB;
        val notBits = (~maskA) & 0xF;

        Console.OUT.println("and=" + andBits + " or=" + orBits + " xor=" + xorBits + " not=" + notBits);
    }
}

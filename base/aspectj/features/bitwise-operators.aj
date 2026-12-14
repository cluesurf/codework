public class BitwiseOperators {
    public static int[] compute() {
        int maskA = 0b1100;
        int maskB = 0b1010;
        int and = maskA & maskB;        // 0b1000 (8)
        int or = maskA | maskB;         // 0b1110 (14)
        int xor = maskA ^ maskB;        // 0b0110 (6)
        int notA = (~maskA) & 0b1111;   // 0b0011 (3)
        return new int[] { and, or, xor, notA };
    }
}

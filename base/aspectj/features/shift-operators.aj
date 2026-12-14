public class ShiftOperators {
    public static int[] shifts() {
        int left = 3 << 2;          // 12
        int arithRight = -16 >> 2;  // -4
        int logicRight = -16 >>> 2; // 1073741820
        return new int[] { left, arithRight, logicRight };
    }
}

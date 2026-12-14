public class ShiftDemo {
    public static List<Integer> compute() {
        Integer leftShift = 3 << 2;
        Integer arithRight = -16 >> 2;
        Integer logicalRight = -16 >>> 2;
        return new List<Integer>{ leftShift, arithRight, logicalRight };
    }
}

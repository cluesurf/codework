public class BitwiseDemo {
    public static List<Integer> compute() {
        Integer maskA = 12; // 0b1100
        Integer maskB = 10; // 0b1010
        return new List<Integer>{
            maskA & maskB,
            maskA | maskB,
            maskA ^ maskB,
            (~maskA) & 15
        };
    }
}

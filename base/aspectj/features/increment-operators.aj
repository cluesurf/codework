public class IncrementOperators {
    public static int[] run() {
        int counter = 5;
        int before = counter++; // 5, counter becomes 6
        int after = ++counter;  // 7, counter becomes 7
        return new int[] { before, after, counter }; // { 5, 7, 7 }
    }
}

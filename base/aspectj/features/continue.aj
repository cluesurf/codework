public class ContinueLoop {
    public static int sumPositive() {
        int[] items = { 3, -1, 4, -2, 5 };
        int total = 0;
        for (int item : items) {
            if (item < 0) {
                continue;
            }
            total += item;
        }
        return total; // 12
    }
}

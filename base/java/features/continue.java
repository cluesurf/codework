public class ContinueLoop {
    static int sumPositive(int[] items) {
        int total = 0;
        for (int item : items) {
            if (item < 0) {
                continue;
            }
            total += item;
        }
        return total;
    }

    public static void main(String[] args) {
        System.out.println(sumPositive(new int[] {3, -1, 4, -2, 5}));
        System.out.println(sumPositive(new int[] {-5, -1}));
    }
}

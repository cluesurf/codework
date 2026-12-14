public class EarlyReturn {
    static int firstEven(int[] nums) {
        for (int num : nums) {
            if (num % 2 == 0) {
                return num;
            }
        }
        return -1;
    }

    public static void main(String[] args) {
        System.out.println(firstEven(new int[] {1, 3, 8, 10}));
        System.out.println(firstEven(new int[] {1, 3, 5}));
    }
}

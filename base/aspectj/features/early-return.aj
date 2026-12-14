public class EarlyReturn {
    public static int firstEven(int[] nums) {
        for (int num : nums) {
            if (num % 2 == 0) {
                return num;
            }
        }
        return -1;
    }
}

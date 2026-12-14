public class ArrayBoundsChecking {
    static int readAt(int[] nums, int index) {
        return nums[index];
    }

    public static int[] run() {
        int[] nums = { 10, 20, 30 };
        int valid = readAt(nums, 2);
        int caught = 0;
        try {
            readAt(nums, 5);
        } catch (ArrayIndexOutOfBoundsException error) {
            caught = 1;
        }
        return new int[] { valid, caught }; // { 30, 1 }
    }
}

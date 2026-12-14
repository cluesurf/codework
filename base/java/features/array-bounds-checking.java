public class ArrayBoundsChecking {
    static int readAt(int[] nums, int index) {
        return nums[index];
    }

    public static void main(String[] args) {
        int[] nums = {10, 20, 30};
        System.out.println(readAt(nums, 2));
        try {
            readAt(nums, 5);
        } catch (ArrayIndexOutOfBoundsException error) {
            System.out.println("bounds error: " + error.getMessage());
        }
    }
}

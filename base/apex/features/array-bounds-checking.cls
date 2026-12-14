public class BoundsDemo {
    public static Integer readAt(List<Integer> nums, Integer index) {
        return nums[index];
    }

    public static Integer sample() {
        List<Integer> nums = new List<Integer>{ 10, 20, 30 };
        // readAt(nums, 5) throws System.ListException: List index out of bounds
        return readAt(nums, 2);
    }
}

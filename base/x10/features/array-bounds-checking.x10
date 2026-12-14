public class ArrayBoundsChecking {
    public static def readAt(nums: Rail[Long], index: Long): Long {
        return nums(index);
    }

    public static def main(args: Rail[String]) {
        val nums = [10, 20, 30];
        Console.OUT.println(readAt(nums, 2));
        try {
            readAt(nums, 5);
        } catch (err: ArrayIndexOutOfBoundsException) {
            Console.OUT.println("bounds error caught");
        }
    }
}

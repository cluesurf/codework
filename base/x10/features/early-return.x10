public class EarlyReturn {
    public static def firstEven(nums: Rail[Long]): Long {
        for (value in nums) {
            if (value % 2 == 0) {
                return value;
            }
        }
        return -1;
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(firstEven([1, 3, 8, 10]));
        Console.OUT.println(firstEven([1, 3, 5]));
    }
}

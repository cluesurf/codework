public class EvenFinder {
    public static Integer firstEven(List<Integer> nums) {
        for (Integer n : nums) {
            if (Math.mod(n, 2) == 0) {
                return n;
            }
        }
        return -1;
    }
}

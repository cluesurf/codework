public class PositiveSum {
    public static Integer sumPositives() {
        List<Integer> items = new List<Integer>{ 3, -1, 4, -2, 5 };
        Integer total = 0;
        for (Integer item : items) {
            if (item < 0) {
                continue;
            }
            total += item;
        }
        return total;
    }
}
